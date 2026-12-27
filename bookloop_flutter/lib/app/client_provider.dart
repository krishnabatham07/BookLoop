import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import '../config/app_config.dart';

/// Singleton Serverpod [Client] configured at app startup and injected via Riverpod.
final clientProvider = Provider<Client>((ref) {
  throw UnimplementedError('clientProvider must be overridden in main()');
});

/// Resolves the Serverpod backend URL from `--dart-define=SERVER_URL=...`,
/// `assets/config.json`, or Android emulator loopback in debug builds.
Future<String> resolveServerUrl() async {
  const envUrl = String.fromEnvironment('SERVER_URL');
  if (envUrl.isNotEmpty) {
    return envUrl.endsWith('/') ? envUrl : '$envUrl/';
  }

  try {
    final config = await AppConfig.loadConfig();
    if (config.apiUrl != null && config.apiUrl!.isNotEmpty) {
      final url = config.apiUrl!;
      return url.endsWith('/') ? url : '$url/';
    }
  } catch (_) {}

  if (kReleaseMode) {
    throw StateError(
      'SERVER_URL must be configured via --dart-define=SERVER_URL=... '
      'or assets/config.json for production builds.',
    );
  }
  return 'http://$localhost:8080/';
}

Future<Client> createBookLoopClient() async {
  final url = await resolveServerUrl();
  final client = Client(url)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  await client.auth.initialize();
  return client;
}
