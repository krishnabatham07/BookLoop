import 'package:serverpod/serverpod.dart' hide HealthStatus;

import '../generated/protocol.dart';

class HealthEndpoint extends Endpoint {
  /// Public health check verifying Serverpod API and PostgreSQL connectivity.
  Future<HealthStatus> check(Session session) async {
    var dbOk = false;
    try {
      await College.db.count(session);
      dbOk = true;
    } catch (_) {
      dbOk = false;
    }

    return HealthStatus(
      status: dbOk ? 'ok' : 'degraded',
      databaseConnected: dbOk,
      serverTime: DateTime.now().toUtc(),
      version: '1.0.0',
    );
  }
}
