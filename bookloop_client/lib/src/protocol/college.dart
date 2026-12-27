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

abstract class College implements _i1.SerializableModel {
  College._({
    this.id,
    required this.name,
    required this.city,
    this.emailDomain,
    bool? isActive,
    DateTime? createdAt,
  }) : isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory College({
    int? id,
    required String name,
    required String city,
    String? emailDomain,
    bool? isActive,
    DateTime? createdAt,
  }) = _CollegeImpl;

  factory College.fromJson(Map<String, dynamic> jsonSerialization) {
    return College(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      city: jsonSerialization['city'] as String,
      emailDomain: jsonSerialization['emailDomain'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String city;

  String? emailDomain;

  bool isActive;

  DateTime createdAt;

  /// Returns a shallow copy of this [College]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  College copyWith({
    int? id,
    String? name,
    String? city,
    String? emailDomain,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'College',
      if (id != null) 'id': id,
      'name': name,
      'city': city,
      if (emailDomain != null) 'emailDomain': emailDomain,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CollegeImpl extends College {
  _CollegeImpl({
    int? id,
    required String name,
    required String city,
    String? emailDomain,
    bool? isActive,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         city: city,
         emailDomain: emailDomain,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [College]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  College copyWith({
    Object? id = _Undefined,
    String? name,
    String? city,
    Object? emailDomain = _Undefined,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return College(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      city: city ?? this.city,
      emailDomain: emailDomain is String? ? emailDomain : this.emailDomain,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
