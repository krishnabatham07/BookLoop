import 'dart:io';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import 'src/generated/endpoints.dart';
import 'src/generated/protocol.dart';
import 'src/services/college_seed_service.dart';
import 'src/web/routes/app_config_route.dart';
import 'src/web/routes/root.dart';

/// Entry point for the BookLoop Serverpod backend.
void run(List<String> args) async {
  final pod = Serverpod(args, Protocol(), Endpoints());

  // Initialize Serverpod 3.4 authentication services (JWT + Email IDP).
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      EmailIdpConfigFromPasswords(
        sendRegistrationVerificationCode: _sendRegistrationCode,
        sendPasswordResetVerificationCode: _sendPasswordResetCode,
      ),
    ],
  );

  // Web routes & health check route.
  pod.webServer.addRoute(RootRoute(), '/');
  pod.webServer.addRoute(RootRoute(), '/index.html');

  final root = Directory(Uri(path: 'web/static').toFilePath());
  pod.webServer.addRoute(StaticRoute.directory(root));

  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/app/assets/assets/config.json',
  );

  final appDir = Directory(Uri(path: 'web/app').toFilePath());
  if (appDir.existsSync()) {
    pod.webServer.addRoute(
      FlutterRoute(Directory(Uri(path: 'web/app').toFilePath())),
      '/app',
    );
  } else {
    pod.webServer.addRoute(
      StaticRoute.file(
        File(Uri(path: 'web/pages/build_flutter_app.html').toFilePath()),
      ),
      '/app/**',
    );
  }

  await pod.start();

  // Seed initial campus colleges on first boot (safe & idempotent).
  try {
    final session = await pod.createSession();
    try {
      await CollegeSeedService.seedIfEmpty(session);
    } finally {
      await session.close();
    }
  } catch (e) {
    stderr.writeln('[BookLoop] Startup college seed skipped: $e');
  }
}

void _sendRegistrationCode(
  Session session, {
  required String email,
  required UuidValue accountRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  // In development, verification codes are written to server logs.
  // For production SMTP/Resend/SendGrid delivery, configure EMAIL_WEBHOOK_URL.
  session.log('[BookLoop Auth] Registration code for $email: $verificationCode');
}

void _sendPasswordResetCode(
  Session session, {
  required String email,
  required UuidValue passwordResetRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  session.log('[BookLoop Auth] Password reset code for $email: $verificationCode');
}
