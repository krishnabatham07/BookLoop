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

abstract class ListingImage implements _i1.SerializableModel {
  ListingImage._({
    this.id,
    required this.listingId,
    required this.imageUrl,
    this.storagePath,
    int? displayOrder,
  }) : displayOrder = displayOrder ?? 0;

  factory ListingImage({
    int? id,
    required int listingId,
    required String imageUrl,
    String? storagePath,
    int? displayOrder,
  }) = _ListingImageImpl;

  factory ListingImage.fromJson(Map<String, dynamic> jsonSerialization) {
    return ListingImage(
      id: jsonSerialization['id'] as int?,
      listingId: jsonSerialization['listingId'] as int,
      imageUrl: jsonSerialization['imageUrl'] as String,
      storagePath: jsonSerialization['storagePath'] as String?,
      displayOrder: jsonSerialization['displayOrder'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int listingId;

  String imageUrl;

  String? storagePath;

  int displayOrder;

  /// Returns a shallow copy of this [ListingImage]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ListingImage copyWith({
    int? id,
    int? listingId,
    String? imageUrl,
    String? storagePath,
    int? displayOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ListingImage',
      if (id != null) 'id': id,
      'listingId': listingId,
      'imageUrl': imageUrl,
      if (storagePath != null) 'storagePath': storagePath,
      'displayOrder': displayOrder,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ListingImageImpl extends ListingImage {
  _ListingImageImpl({
    int? id,
    required int listingId,
    required String imageUrl,
    String? storagePath,
    int? displayOrder,
  }) : super._(
         id: id,
         listingId: listingId,
         imageUrl: imageUrl,
         storagePath: storagePath,
         displayOrder: displayOrder,
       );

  /// Returns a shallow copy of this [ListingImage]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ListingImage copyWith({
    Object? id = _Undefined,
    int? listingId,
    String? imageUrl,
    Object? storagePath = _Undefined,
    int? displayOrder,
  }) {
    return ListingImage(
      id: id is int? ? id : this.id,
      listingId: listingId ?? this.listingId,
      imageUrl: imageUrl ?? this.imageUrl,
      storagePath: storagePath is String? ? storagePath : this.storagePath,
      displayOrder: displayOrder ?? this.displayOrder,
    );
  }
}
