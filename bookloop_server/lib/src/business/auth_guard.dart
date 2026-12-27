import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Centralized server-side authentication and authorization guard.
/// Always derives identity from Serverpod's authenticated session — never from
/// client-supplied user IDs or role claims.
abstract final class AuthGuard {
  static String requireAuthUserId(Session session) {
    final authInfo = session.authenticated;
    if (authInfo == null || authInfo.userIdentifier.isEmpty) {
      throw BookLoopException(
        message: 'Authentication required. Please sign in to continue.',
        code: 'unauthenticated',
      );
    }
    return authInfo.userIdentifier;
  }

  static Future<UserProfile?> optionalProfile(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null || authInfo.userIdentifier.isEmpty) {
      return null;
    }
    return UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authInfo.userIdentifier),
    );
  }

  static Future<UserProfile> requireProfile(
    Session session, {
    bool allowSuspended = false,
  }) async {
    final authUserId = requireAuthUserId(session);
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null) {
      throw BookLoopException(
        message: 'Please complete your student profile onboarding first.',
        code: 'profile_incomplete',
      );
    }
    if (!allowSuspended && profile.isSuspended) {
      throw BookLoopException(
        message: 'Your account is currently suspended. Contact campus support.',
        code: 'account_suspended',
      );
    }
    return profile;
  }

  static Future<UserProfile> requireAdmin(Session session) async {
    final profile = await requireProfile(session);
    if (profile.role != 'admin') {
      throw BookLoopException(
        message: 'Administrator privileges are required for this action.',
        code: 'forbidden',
      );
    }
    return profile;
  }

  static void requireOwner({
    required int ownerId,
    required UserProfile actor,
    bool allowAdmin = true,
  }) {
    if (ownerId == actor.id) return;
    if (allowAdmin && actor.role == 'admin') return;
    throw BookLoopException(
      message: 'You do not have permission to modify this resource.',
      code: 'forbidden',
    );
  }

  static void requireParticipant({
    required int buyerId,
    required int sellerId,
    required UserProfile actor,
    bool allowAdmin = false,
  }) {
    if (actor.id == buyerId || actor.id == sellerId) return;
    if (allowAdmin && actor.role == 'admin') return;
    throw BookLoopException(
      message: 'You are not a participant in this record.',
      code: 'forbidden',
    );
  }
}
