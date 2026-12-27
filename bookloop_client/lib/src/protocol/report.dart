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

import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class Report implements _i1.SerializableModel {
  Report._({
    this.id,
    required this.reporterId,
    required this.listingId,
    required this.reason,
    this.description,
    String? status,
    this.adminNotes,
    DateTime? createdAt,
    this.resolvedAt,
  }) : status = status ?? 'open',
       createdAt = createdAt ?? DateTime.now();

  factory Report({
    int? id,
    required int reporterId,
    required int listingId,
    required String reason,
    String? description,
    String? status,
    String? adminNotes,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) = _ReportImpl;

  factory Report.fromJson(Map<String, dynamic> jsonSerialization) {
    return Report(
      id: jsonSerialization['id'] as int?,
      reporterId: jsonSerialization['reporterId'] as int,
      listingId: jsonSerialization['listingId'] as int,
      reason: jsonSerialization['reason'] as String,
      description: jsonSerialization['description'] as String?,
      status: jsonSerialization['status'] as String?,
      adminNotes: jsonSerialization['adminNotes'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int reporterId;

  int listingId;

  String reason;

  String? description;

  String status;

  String? adminNotes;

  DateTime createdAt;

  DateTime? resolvedAt;

  /// Returns a shallow copy of this [Report]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Report copyWith({
    int? id,
    int? reporterId,
    int? listingId,
    String? reason,
    String? description,
    String? status,
    String? adminNotes,
    DateTime? createdAt,
    DateTime? resolvedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Report',
      if (id != null) 'id': id,
      'reporterId': reporterId,
      'listingId': listingId,
      'reason': reason,
      if (description != null) 'description': description,
      'status': status,
      if (adminNotes != null) 'adminNotes': adminNotes,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReportImpl extends Report {
  _ReportImpl({
    int? id,
    required int reporterId,
    required int listingId,
    required String reason,
    String? description,
    String? status,
    String? adminNotes,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         reporterId: reporterId,
         listingId: listingId,
         reason: reason,
         description: description,
         status: status,
         adminNotes: adminNotes,
         createdAt: createdAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [Report]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Report copyWith({
    Object? id = _Undefined,
    int? reporterId,
    int? listingId,
    String? reason,
    Object? description = _Undefined,
    String? status,
    Object? adminNotes = _Undefined,
    DateTime? createdAt,
    Object? resolvedAt = _Undefined,
  }) {
    return Report(
      id: id is int? ? id : this.id,
      reporterId: reporterId ?? this.reporterId,
      listingId: listingId ?? this.listingId,
      reason: reason ?? this.reason,
      description: description is String? ? description : this.description,
      status: status ?? this.status,
      adminNotes: adminNotes is String? ? adminNotes : this.adminNotes,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt is DateTime? ? resolvedAt : this.resolvedAt,
    );
  }
}
