import 'package:bookloop_client/bookloop_client.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

/// Manages Firebase Cloud Messaging exclusively for push notifications.
/// Gracefully no-ops if Firebase platform config is not yet bundled in dev.
class FcmService {
  static bool _initialized = false;

  static Future<void> initializeSafely() async {
    if (_initialized || kIsWeb) return;
    try {
      await Firebase.initializeApp();
      final messaging = FirebaseMessaging.instance;
      await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      _initialized = true;
    } catch (e) {
      debugPrint('[BookLoop FCM] Skipped Firebase init: $e');
    }
  }

  static Future<void> syncDeviceToken(Client client) async {
    if (!_initialized || kIsWeb) return;
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null && token.isNotEmpty) {
        await client.auth.registerFcmToken(token);
      }
      FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
        try {
          await client.auth.registerFcmToken(newToken);
        } catch (_) {}
      });
    } catch (e) {
      debugPrint('[BookLoop FCM] Token sync skipped: $e');
    }
  }
}
