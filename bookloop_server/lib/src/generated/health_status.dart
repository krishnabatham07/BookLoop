/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod/serverpod.dart' as _i1;

abstract class HealthStatus
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  HealthStatus._({
    required this.status,
    required this.databaseConnected,
    required this.serverTime,
    required this.version,
  });

  factory HealthStatus({
    required String status,
    required bool databaseConnected,
    required DateTime serverTime,
    required String version,
  }) = _HealthStatusImpl;

  factory HealthStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return HealthStatus(
      status: jsonSerialization['status'] as String,
      databaseConnected: _i1.BoolJsonExtension.fromJson(
        jsonSerialization['databaseConnected'],
      ),
      serverTime: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverTime'],
      ),
      version: jsonSerialization['version'] as String,
    );
  }

  String status;

  bool databaseConnected;

  DateTime serverTime;

  String version;

  /// Returns a shallow copy of this [HealthStatus]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  HealthStatus copyWith({
    String? status,
    bool? databaseConnected,
    DateTime? serverTime,
    String? version,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HealthStatus',
      'status': status,
      'databaseConnected': databaseConnected,
      'serverTime': serverTime.toJson(),
      'version': version,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HealthStatus',
      'status': status,
      'databaseConnected': databaseConnected,
      'serverTime': serverTime.toJson(),
      'version': version,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _HealthStatusImpl extends HealthStatus {
  _HealthStatusImpl({
    required String status,
    required bool databaseConnected,
    required DateTime serverTime,
    required String version,
  }) : super._(
         status: status,
         databaseConnected: databaseConnected,
         serverTime: serverTime,
         version: version,
       );

  /// Returns a shallow copy of this [HealthStatus]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  HealthStatus copyWith({
    String? status,
    bool? databaseConnected,
    DateTime? serverTime,
    String? version,
  }) {
    return HealthStatus(
      status: status ?? this.status,
      databaseConnected: databaseConnected ?? this.databaseConnected,
      serverTime: serverTime ?? this.serverTime,
      version: version ?? this.version,
    );
  }
}
