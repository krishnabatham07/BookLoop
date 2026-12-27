import 'package:serverpod/serverpod.dart';

import '../business/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/notification_service.dart';
import '../utils/validators.dart';

/// Backend-enforced administrative moderation & campus management operations.
/// Every method verifies `role == 'admin'` from the database via [AuthGuard.requireAdmin].
class AdminEndpoint extends Endpoint {
  Future<AdminStats> getPlatformStats(Session session) async {
    await AuthGuard.requireAdmin(session);

    final counts = await Future.wait([
      UserProfile.db.count(session),
      UserProfile.db.count(
        session,
        where: (t) => t.verificationStatus.equals('verified'),
      ),
      UserProfile.db.count(
        session,
        where: (t) => t.verificationStatus.equals('pending'),
      ),
      Listing.db.count(session),
      Listing.db.count(session, where: (t) => t.status.equals('available')),
      Report.db.count(session, where: (t) => t.status.equals('open')),
      BookTransaction.db.count(
        session,
        where: (t) => t.status.inSet({'sold', 'returned', 'completed'}),
      ),
      College.db.count(session, where: (t) => t.isActive.equals(true)),
    ]);

    return AdminStats(
      totalUsers: counts[0],
      verifiedUsers: counts[1],
      pendingVerifications: counts[2],
      totalListings: counts[3],
      activeListings: counts[4],
      openReports: counts[5],
      completedTransactions: counts[6],
      activeColleges: counts[7],
    );
  }

  Future<List<UserProfile>> getPendingVerifications(Session session) async {
    await AuthGuard.requireAdmin(session);
    return UserProfile.db.find(
      session,
      where: (t) => t.verificationStatus.equals('pending'),
      orderBy: (t) => t.createdAt,
      limit: 100,
    );
  }

  Future<UserProfile> setStudentVerification(
    Session session, {
    required int userId,
    required bool approve,
    String? notes,
  }) async {
    await AuthGuard.requireAdmin(session);
    final target = await UserProfile.db.findById(session, userId);
    if (target == null) {
      throw BookLoopException(message: 'User not found.', code: 'not_found');
    }

    final status = approve ? 'verified' : 'rejected';
    final updated = await UserProfile.db.updateRow(
      session,
      target.copyWith(
        verificationStatus: status,
        verificationNotes: Validators.optionalTrimmed(notes, maxLength: 400),
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    await NotificationService.notifyUser(
      session,
      userId: target.id!,
      title: approve ? 'Student Verified!' : 'Verification Needs Attention',
      body: approve
          ? 'Your student identity has been approved by campus admins.'
          : (notes?.trim().isNotEmpty == true
                ? notes!.trim()
                : 'Your verification request was declined. Update your details and try again.'),
      type: 'verification',
      referenceId: target.id,
    );

    return updated;
  }

  Future<List<Report>> getReports(
    Session session, {
    String? status,
  }) async {
    await AuthGuard.requireAdmin(session);
    return Report.db.find(
      session,
      where: (t) =>
          (status != null && status.isNotEmpty)
              ? t.status.equals(status)
              : Constant.bool(true),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: 100,
    );
  }

  Future<Report> resolveReport(
    Session session, {
    required int reportId,
    required String status,
    String? adminNotes,
    bool removeListing = false,
  }) async {
    await AuthGuard.requireAdmin(session);
    const allowed = {'reviewing', 'resolved', 'dismissed'};
    if (!allowed.contains(status)) {
      throw BookLoopException(
        message: 'Invalid report status: $status.',
        code: 'invalid_status',
      );
    }

    final report = await Report.db.findById(session, reportId);
    if (report == null) {
      throw BookLoopException(message: 'Report not found.', code: 'not_found');
    }

    final now = DateTime.now().toUtc();
    if (removeListing) {
      final listing = await Listing.db.findById(session, report.listingId);
      if (listing != null && listing.status != 'removed') {
        await Listing.db.updateRow(
          session,
          listing.copyWith(status: 'removed', updatedAt: now),
        );
        await NotificationService.notifyUser(
          session,
          userId: listing.sellerId,
          title: 'Listing Removed by Moderation',
          body: 'Your listing "${listing.title}" was removed after review.',
          type: 'listing_update',
          referenceId: listing.id,
        );
      }
    }

    return Report.db.updateRow(
      session,
      report.copyWith(
        status: status,
        adminNotes: Validators.optionalTrimmed(adminNotes, maxLength: 500),
        resolvedAt: (status == 'resolved' || status == 'dismissed') ? now : null,
      ),
    );
  }

  Future<bool> removeListingAsAdmin(
    Session session, {
    required int listingId,
    String? reason,
  }) async {
    await AuthGuard.requireAdmin(session);
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null) {
      throw BookLoopException(message: 'Listing not found.', code: 'not_found');
    }
    await Listing.db.updateRow(
      session,
      listing.copyWith(status: 'removed', updatedAt: DateTime.now().toUtc()),
    );
    await NotificationService.notifyUser(
      session,
      userId: listing.sellerId,
      title: 'Listing Removed',
      body: reason?.trim().isNotEmpty == true
          ? 'Your listing "${listing.title}" was removed: ${reason!.trim()}'
          : 'Your listing "${listing.title}" was removed by an administrator.',
      type: 'listing_update',
      referenceId: listing.id,
    );
    return true;
  }

  Future<UserProfile> setUserSuspension(
    Session session, {
    required int userId,
    required bool suspended,
  }) async {
    final admin = await AuthGuard.requireAdmin(session);
    if (admin.id == userId) {
      throw BookLoopException(
        message: 'You cannot suspend your own administrator account.',
        code: 'forbidden',
      );
    }
    final target = await UserProfile.db.findById(session, userId);
    if (target == null) {
      throw BookLoopException(message: 'User not found.', code: 'not_found');
    }
    return UserProfile.db.updateRow(
      session,
      target.copyWith(
        isSuspended: suspended,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<College> upsertCollege(
    Session session, {
    int? collegeId,
    required String name,
    required String city,
    String? emailDomain,
    bool isActive = true,
  }) async {
    await AuthGuard.requireAdmin(session);
    final cleanName = Validators.requireNonEmpty(name, 'College name', maxLength: 160);
    final cleanCity = Validators.requireNonEmpty(city, 'City', maxLength: 80);
    final cleanDomain = Validators.optionalTrimmed(emailDomain, maxLength: 100)
        ?.toLowerCase()
        .replaceFirst('@', '');

    if (collegeId != null) {
      final existing = await College.db.findById(session, collegeId);
      if (existing == null) {
        throw BookLoopException(
          message: 'College not found.',
          code: 'not_found',
        );
      }
      return College.db.updateRow(
        session,
        existing.copyWith(
          name: cleanName,
          city: cleanCity,
          emailDomain: cleanDomain,
          isActive: isActive,
        ),
      );
    }

    return College.db.insertRow(
      session,
      College(
        name: cleanName,
        city: cleanCity,
        emailDomain: cleanDomain,
        isActive: isActive,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }
}
