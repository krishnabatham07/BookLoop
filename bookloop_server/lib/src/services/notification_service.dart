import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Persists notifications in PostgreSQL and dispatches push notifications via
/// Firebase Cloud Messaging using server-side-only credentials.
abstract final class NotificationService {
  static Future<AppNotification> notifyUser(
    Session session, {
    required int userId,
    required String title,
    required String body,
    required String type,
    int? referenceId,
    Transaction? transaction,
  }) async {
    final notification = await AppNotification.db.insertRow(
      session,
      AppNotification(
        userId: userId,
        title: title,
        body: body,
        type: type,
        referenceId: referenceId,
        isRead: false,
        createdAt: DateTime.now().toUtc(),
      ),
      transaction: transaction,
    );

    // Fire-and-forget FCM dispatch (never blocks or fails core business flows).
    if (transaction == null) {
      await _tryDispatchFcm(session, notification);
    }

    return notification;
  }

  static Future<void> _tryDispatchFcm(
    Session session,
    AppNotification notification,
  ) async {
    try {
      final recipient = await UserProfile.db.findById(
        session,
        notification.userId,
      );
      if (recipient == null ||
          !recipient.notificationsEnabled ||
          recipient.fcmToken == null ||
          recipient.fcmToken!.trim().isEmpty) {
        return;
      }

      // Server-side-only FCM configuration (set via Serverpod passwords or env vars).
      final fcmProjectId =
          session.passwords['fcmProjectId'] ??
          Platform.environment['FCM_PROJECT_ID'];
      final fcmAccessToken =
          session.passwords['fcmAccessToken'] ??
          Platform.environment['FCM_ACCESS_TOKEN'];

      if (fcmProjectId == null ||
          fcmProjectId.isEmpty ||
          fcmAccessToken == null ||
          fcmAccessToken.isEmpty) {
        session.log(
          '[FCM] Push skipped (FCM_PROJECT_ID/FCM_ACCESS_TOKEN not configured). '
          'Saved in-app notification #${notification.id} for user #${notification.userId}.',
          level: LogLevel.debug,
        );
        return;
      }

      final uri = Uri.parse(
        'https://fcm.googleapis.com/v1/projects/$fcmProjectId/messages:send',
      );
      final payload = {
        'message': {
          'token': recipient.fcmToken,
          'notification': {
            'title': notification.title,
            'body': notification.body,
          },
          'data': {
            'type': notification.type,
            if (notification.referenceId != null)
              'referenceId': notification.referenceId.toString(),
            'notificationId': notification.id?.toString() ?? '',
          },
        },
      };

      final response = await http
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $fcmAccessToken',
            },
            body: jsonEncode(payload),
          )
          .timeout(const Duration(seconds: 5));

      if (response.statusCode >= 400) {
        session.log(
          '[FCM] Delivery failed (${response.statusCode}): ${response.body}',
          level: LogLevel.warning,
        );
      }
    } catch (e, st) {
      session.log(
        '[FCM] Exception dispatching push: $e',
        level: LogLevel.warning,
        stackTrace: st,
      );
    }
  }
}
