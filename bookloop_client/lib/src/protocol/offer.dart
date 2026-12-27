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

abstract class Offer implements _i1.SerializableModel {
  Offer._({
    this.id,
    required this.listingId,
    required this.buyerId,
    required this.sellerId,
    this.proposedPrice,
    required this.offerType,
    this.proposedExchangeBook,
    this.rentalDays,
    this.message,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? 'pending',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Offer({
    int? id,
    required int listingId,
    required int buyerId,
    required int sellerId,
    double? proposedPrice,
    required String offerType,
    String? proposedExchangeBook,
    int? rentalDays,
    String? message,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _OfferImpl;

  factory Offer.fromJson(Map<String, dynamic> jsonSerialization) {
    return Offer(
      id: jsonSerialization['id'] as int?,
      listingId: jsonSerialization['listingId'] as int,
      buyerId: jsonSerialization['buyerId'] as int,
      sellerId: jsonSerialization['sellerId'] as int,
      proposedPrice: (jsonSerialization['proposedPrice'] as num?)?.toDouble(),
      offerType: jsonSerialization['offerType'] as String,
      proposedExchangeBook:
          jsonSerialization['proposedExchangeBook'] as String?,
      rentalDays: jsonSerialization['rentalDays'] as int?,
      message: jsonSerialization['message'] as String?,
      status: jsonSerialization['status'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int listingId;

  int buyerId;

  int sellerId;

  double? proposedPrice;

  String offerType;

  String? proposedExchangeBook;

  int? rentalDays;

  String? message;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Offer]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Offer copyWith({
    int? id,
    int? listingId,
    int? buyerId,
    int? sellerId,
    double? proposedPrice,
    String? offerType,
    String? proposedExchangeBook,
    int? rentalDays,
    String? message,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Offer',
      if (id != null) 'id': id,
      'listingId': listingId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      if (proposedPrice != null) 'proposedPrice': proposedPrice,
      'offerType': offerType,
      if (proposedExchangeBook != null)
        'proposedExchangeBook': proposedExchangeBook,
      if (rentalDays != null) 'rentalDays': rentalDays,
      if (message != null) 'message': message,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OfferImpl extends Offer {
  _OfferImpl({
    int? id,
    required int listingId,
    required int buyerId,
    required int sellerId,
    double? proposedPrice,
    required String offerType,
    String? proposedExchangeBook,
    int? rentalDays,
    String? message,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         listingId: listingId,
         buyerId: buyerId,
         sellerId: sellerId,
         proposedPrice: proposedPrice,
         offerType: offerType,
         proposedExchangeBook: proposedExchangeBook,
         rentalDays: rentalDays,
         message: message,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Offer]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Offer copyWith({
    Object? id = _Undefined,
    int? listingId,
    int? buyerId,
    int? sellerId,
    Object? proposedPrice = _Undefined,
    String? offerType,
    Object? proposedExchangeBook = _Undefined,
    Object? rentalDays = _Undefined,
    Object? message = _Undefined,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Offer(
      id: id is int? ? id : this.id,
      listingId: listingId ?? this.listingId,
      buyerId: buyerId ?? this.buyerId,
      sellerId: sellerId ?? this.sellerId,
      proposedPrice: proposedPrice is double?
          ? proposedPrice
          : this.proposedPrice,
      offerType: offerType ?? this.offerType,
      proposedExchangeBook: proposedExchangeBook is String?
          ? proposedExchangeBook
          : this.proposedExchangeBook,
      rentalDays: rentalDays is int? ? rentalDays : this.rentalDays,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
