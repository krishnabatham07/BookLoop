import 'dart:io';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' show AuthServices;

import '../business/auth_guard.dart';
import '../generated/protocol.dart';
import '../utils/validators.dart';

/// Handles BookLoop session-bound account operations alongside Serverpod's
/// [EmailIdpEndpoint] and [JwtRefreshEndpoint].
class AuthEndpoint extends Endpoint {
  /// Returns the currently authenticated student's [UserProfile], or null if
  /// not signed in or onboarding is not yet completed.
  Future<UserProfile?> getCurrentUser(Session session) async {
    return AuthGuard.optionalProfile(session);
  }

  /// Creates or completes the authenticated student's onboarding profile.
  /// Automatically verifies students whose email matches their college domain;
  /// otherwise queues them for admin-assisted verification.
  Future<UserProfile> completeOnboarding(
    Session session, {
    required String name,
    required String email,
    required int collegeId,
    required String branch,
    required String academicYear,
    String? profileImage,
  }) async {
    final authUserId = AuthGuard.requireAuthUserId(session);
    final cleanName = Validators.requireNonEmpty(name, 'Name', maxLength: 100);
    final cleanEmail = Validators.requireNonEmpty(
      email,
      'Email',
      maxLength: 160,
    ).toLowerCase();
    final cleanBranch = Validators.requireNonEmpty(
      branch,
      'Branch',
      maxLength: 100,
    );
    final cleanYear = Validators.requireNonEmpty(
      academicYear,
      'Academic year',
      maxLength: 40,
    );

    if (!cleanEmail.contains('@') || !cleanEmail.contains('.')) {
      throw BookLoopException(
        message: 'Please provide a valid email address.',
        code: 'invalid_email',
      );
    }

    final college = await College.db.findById(session, collegeId);
    if (college == null || !college.isActive) {
      throw BookLoopException(
        message: 'Selected college is not available.',
        code: 'invalid_college',
      );
    }

    final domainVerified = Validators.matchesCollegeEmailDomain(
      cleanEmail,
      college.emailDomain,
    );
    final verificationStatus = domainVerified ? 'verified' : 'pending';

    final adminEmail =
        (session.passwords['adminEmail'] ?? Platform.environment['ADMIN_EMAIL'])
            ?.trim()
            .toLowerCase();
    final assignedRole = (adminEmail != null && adminEmail == cleanEmail)
        ? 'admin'
        : 'student';

    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    final now = DateTime.now().toUtc();

    if (existing != null) {
      final updated = existing.copyWith(
        name: cleanName,
        email: cleanEmail,
        collegeId: collegeId,
        branch: cleanBranch,
        academicYear: cleanYear,
        profileImage: Validators.optionalTrimmed(profileImage, maxLength: 500) ??
            existing.profileImage,
        verificationStatus: existing.verificationStatus == 'verified'
            ? 'verified'
            : verificationStatus,
        updatedAt: now,
      );
      return UserProfile.db.updateRow(session, updated);
    }

    // Prevent duplicate email claim across different auth accounts.
    final emailTaken = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (emailTaken != null) {
      throw BookLoopException(
        message: 'An account with this email already exists.',
        code: 'email_exists',
      );
    }

    return UserProfile.db.insertRow(
      session,
      UserProfile(
        authUserId: authUserId,
        name: cleanName,
        email: cleanEmail,
        profileImage: Validators.optionalTrimmed(profileImage, maxLength: 500),
        collegeId: collegeId,
        branch: cleanBranch,
        academicYear: cleanYear,
        role: assignedRole,
        verificationStatus: verificationStatus,
        isSuspended: false,
        notificationsEnabled: true,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Registers or clears the authenticated user's FCM device token for push notifications.
  Future<bool> registerFcmToken(Session session, String? fcmToken) async {
    final profile = await AuthGuard.requireProfile(session);
    final updated = profile.copyWith(
      fcmToken: Validators.optionalTrimmed(fcmToken, maxLength: 400),
      updatedAt: DateTime.now().toUtc(),
    );
    await UserProfile.db.updateRow(session, updated);
    return true;
  }

  /// Signs out the current session on the server and clears its push token.
  Future<bool> logout(Session session) async {
    final profile = await AuthGuard.optionalProfile(session);
    if (profile != null) {
      await UserProfile.db.updateRow(
        session,
        profile.copyWith(fcmToken: null, updatedAt: DateTime.now().toUtc()),
      );
    }
    final authInfo = session.authenticated;
    if (authInfo != null) {
      await AuthServices.instance.tokenManager.revokeToken(
        session,
        tokenId: authInfo.authId,
      );
    }
    return true;
  }
}
