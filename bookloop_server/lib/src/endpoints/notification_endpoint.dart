import 'package:serverpod/serverpod.dart';

import '../business/auth_guard.dart';
import '../generated/protocol.dart';
import '../utils/validators.dart';

class NotificationEndpoint extends Endpoint {
  /// Returns paginated notifications for the authenticated student.
  Future<List<AppNotification>> getNotifications(
    Session session, {
    int? page,
    int? pageSize,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    final safePage = Validators.clampPage(page);
    final safeSize = Validators.clampPageSize(pageSize ?? 30);

    return AppNotification.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: safeSize,
      offset: (safePage - 1) * safeSize,
    );
  }

  /// Marks a single notification owned by the caller as read.
  Future<bool> markNotificationRead(
    Session session,
    int notificationId,
  ) async {
    final user = await AuthGuard.requireProfile(session);
    final notif = await AppNotification.db.findById(session, notificationId);
    if (notif == null) {
      throw BookLoopException(
        message: 'Notification not found.',
        code: 'not_found',
      );
    }
    AuthGuard.requireOwner(ownerId: notif.userId, actor: user);

    if (!notif.isRead) {
      await AppNotification.db.updateRow(
        session,
        notif.copyWith(isRead: true),
      );
    }
    return true;
  }

  /// Marks all unread notifications for the authenticated user as read.
  Future<int> markAllRead(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    final unread = await AppNotification.db.find(
      session,
      where: (t) => t.userId.equals(user.id!) & t.isRead.equals(false),
    );
    for (final n in unread) {
      await AppNotification.db.updateRow(session, n.copyWith(isRead: true));
    }
    return unread.length;
  }

  /// Returns count of unread notifications for badge indicators.
  Future<int> getUnreadCount(Session session) async {
    final user = await AuthGuard.optionalProfile(session);
    if (user == null) return 0;
    return AppNotification.db.count(
      session,
      where: (t) => t.userId.equals(user.id!) & t.isRead.equals(false),
    );
  }
}
