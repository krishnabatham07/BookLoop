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

abstract class Favourite implements _i1.SerializableModel {
  Favourite._({
    this.id,
    required this.userId,
    required this.listingId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Favourite({
    int? id,
    required int userId,
    required int listingId,
    DateTime? createdAt,
  }) = _FavouriteImpl;

  factory Favourite.fromJson(Map<String, dynamic> jsonSerialization) {
    return Favourite(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      listingId: jsonSerialization['listingId'] as int,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  int listingId;

  DateTime createdAt;

  /// Returns a shallow copy of this [Favourite]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Favourite copyWith({
    int? id,
    int? userId,
    int? listingId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Favourite',
      if (id != null) 'id': id,
      'userId': userId,
      'listingId': listingId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FavouriteImpl extends Favourite {
  _FavouriteImpl({
    int? id,
    required int userId,
    required int listingId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         listingId: listingId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Favourite]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Favourite copyWith({
    Object? id = _Undefined,
    int? userId,
    int? listingId,
    DateTime? createdAt,
  }) {
    return Favourite(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      listingId: listingId ?? this.listingId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
