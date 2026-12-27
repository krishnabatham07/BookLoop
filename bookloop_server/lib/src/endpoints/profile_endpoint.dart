import 'package:serverpod/serverpod.dart';

import '../business/auth_guard.dart';
import '../business/listing_hydrator.dart';
import '../generated/protocol.dart';
import '../services/notification_service.dart';
import '../utils/validators.dart';

class ProfileEndpoint extends Endpoint {
  /// Returns the authenticated user's full profile.
  Future<UserProfile> getProfile(Session session) async {
    return AuthGuard.requireProfile(session, allowSuspended: true);
  }

  /// Returns a public seller profile summary including active listings and ratings.
  Future<SellerProfileSummary> getSellerProfile(
    Session session,
    int userId,
  ) async {
    final seller = await UserProfile.db.findById(session, userId);
    if (seller == null) {
      throw BookLoopException(
        message: 'Student profile not found.',
        code: 'not_found',
      );
    }
    final viewer = await AuthGuard.optionalProfile(session);
    final college = seller.collegeId != null
        ? await College.db.findById(session, seller.collegeId!)
        : null;

    final listings = await Listing.db.find(
      session,
      where: (t) =>
          t.sellerId.equals(userId) & t.status.equals('available'),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: 30,
    );
    final hydratedListings = await ListingHydrator.hydrateMany(
      session,
      listings,
      viewerProfileId: viewer?.id,
    );

    final reviews = await Review.db.find(
      session,
      where: (t) => t.reviewedUserId.equals(userId),
    );
    final avgRating = reviews.isEmpty
        ? 0.0
        : reviews.fold<int>(0, (sum, r) => sum + r.rating) / reviews.length;

    final completedCount = await BookTransaction.db.count(
      session,
      where: (t) =>
          (t.sellerId.equals(userId) | t.buyerId.equals(userId)) &
          t.status.inSet({'sold', 'returned', 'completed'}),
    );

    return SellerProfileSummary(
      profile: seller.copyWith(fcmToken: null),
      college: college,
      averageRating: avgRating,
      reviewCount: reviews.length,
      activeListingsCount: hydratedListings.length,
      completedDealsCount: completedCount,
      listings: hydratedListings,
    );
  }

  /// Updates the authenticated student's editable profile details.
  Future<UserProfile> updateProfile(
    Session session, {
    required String name,
    int? collegeId,
    String? branch,
    String? academicYear,
    bool? notificationsEnabled,
  }) async {
    final profile = await AuthGuard.requireProfile(session);
    final cleanName = Validators.requireNonEmpty(name, 'Name', maxLength: 100);

    var verificationStatus = profile.verificationStatus;
    var targetCollegeId = profile.collegeId;

    if (collegeId != null && collegeId != profile.collegeId) {
      final college = await College.db.findById(session, collegeId);
      if (college == null || !college.isActive) {
        throw BookLoopException(
          message: 'Selected college is not active.',
          code: 'invalid_college',
        );
      }
      targetCollegeId = collegeId;
      verificationStatus = Validators.matchesCollegeEmailDomain(
        profile.email,
        college.emailDomain,
      )
          ? 'verified'
          : 'pending';
    }

    final updated = profile.copyWith(
      name: cleanName,
      collegeId: targetCollegeId,
      branch: Validators.optionalTrimmed(branch, maxLength: 100) ??
          profile.branch,
      academicYear:
          Validators.optionalTrimmed(academicYear, maxLength: 40) ??
          profile.academicYear,
      notificationsEnabled:
          notificationsEnabled ?? profile.notificationsEnabled,
      verificationStatus: verificationStatus,
      updatedAt: DateTime.now().toUtc(),
    );
    return UserProfile.db.updateRow(session, updated);
  }

  /// Updates the authenticated user's profile image URL after upload.
  Future<UserProfile> updateProfileImage(
    Session session,
    String imageUrl,
  ) async {
    final profile = await AuthGuard.requireProfile(session);
    final cleanUrl = Validators.requireNonEmpty(
      imageUrl,
      'Profile image URL',
      maxLength: 500,
    );
    return UserProfile.db.updateRow(
      session,
      profile.copyWith(
        profileImage: cleanUrl,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Triggers email-domain verification or submits a manual verification request
  /// for colleges without institutional student email domains.
  Future<UserProfile> verifyStudent(
    Session session, {
    String? studentIdNotes,
  }) async {
    final profile = await AuthGuard.requireProfile(session);
    if (profile.collegeId == null) {
      throw BookLoopException(
        message: 'Select your college before requesting verification.',
        code: 'college_required',
      );
    }

    final college = await College.db.findById(session, profile.collegeId!);
    if (college == null) {
      throw BookLoopException(
        message: 'College record not found.',
        code: 'not_found',
      );
    }

    final domainVerified = Validators.matchesCollegeEmailDomain(
      profile.email,
      college.emailDomain,
    );
    final newStatus = domainVerified ? 'verified' : 'pending';

    final updated = await UserProfile.db.updateRow(
      session,
      profile.copyWith(
        verificationStatus: newStatus,
        verificationNotes: Validators.optionalTrimmed(
          studentIdNotes,
          maxLength: 400,
        ),
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    if (domainVerified) {
      await NotificationService.notifyUser(
        session,
        userId: profile.id!,
        title: 'Student Profile Verified',
        body: 'Your campus email for ${college.name} has been verified.',
        type: 'verification',
        referenceId: profile.id,
      );
    }
    return updated;
  }
}
