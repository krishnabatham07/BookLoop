import 'dart:convert';

import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

/// Singleton Serverpod [Client] configured at app startup and injected via Riverpod.
final clientProvider = Provider<Client>((ref) {
  throw UnimplementedError('clientProvider must be overridden in main()');
});

/// Resolves the Serverpod backend URL from `--dart-define=SERVER_URL=...`,
/// `assets/config.json`, or `serverpod_flutter`'s `getServerUrl()` in debug mode.
/// Production builds refuse to point at localhost.
Future<String> resolveServerUrl() async {
  const envUrl = String.fromEnvironment('SERVER_URL');
  if (envUrl.isNotEmpty) {
    return envUrl.endsWith('/') ? envUrl : '$envUrl/';
  }

  try {
    final raw = await rootBundle.loadString('assets/config.json');
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final apiUrl = decoded['apiUrl'] as String?;
    if (apiUrl != null && apiUrl.trim().isNotEmpty) {
      final clean = apiUrl.trim();
      if (!kReleaseMode ||
          (!clean.contains('localhost') && !clean.contains('127.0.0.1'))) {
        return clean.endsWith('/') ? clean : '$clean/';
      }
    }
  } catch (_) {}

  final fallback = await getServerUrl();
  if (kReleaseMode &&
      (fallback.contains('localhost') ||
          fallback.contains('127.0.0.1') ||
          fallback.contains('10.0.2.2'))) {
    throw StateError(
      'Production release build cannot target localhost. '
      'Build with --dart-define=SERVER_URL=https://<your-serverpod-cloud-api-url>/',
    );
  }
  return fallback;
}

extension BookLoopAuthSession on Client {
  FlutterAuthSessionManager get sessionManager => authSessionManager;
}

Future<Client> createBookLoopClient() async {
  final url = await resolveServerUrl();
  final authManager = FlutterAuthSessionManager();
  final client = Client(url)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = authManager;
  await authManager.initialize();
  return client;
}
