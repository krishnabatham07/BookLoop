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

abstract class BookTransaction implements _i1.SerializableModel {
  BookTransaction._({
    this.id,
    required this.listingId,
    required this.buyerId,
    required this.sellerId,
    this.offerId,
    required this.transactionType,
    required this.status,
    this.agreedPrice,
    this.exchangeNotes,
    this.meetupLocation,
    bool? buyerConfirmedHandover,
    bool? sellerConfirmedHandover,
    DateTime? createdAt,
    this.completedAt,
  }) : buyerConfirmedHandover = buyerConfirmedHandover ?? false,
       sellerConfirmedHandover = sellerConfirmedHandover ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory BookTransaction({
    int? id,
    required int listingId,
    required int buyerId,
    required int sellerId,
    int? offerId,
    required String transactionType,
    required String status,
    double? agreedPrice,
    String? exchangeNotes,
    String? meetupLocation,
    bool? buyerConfirmedHandover,
    bool? sellerConfirmedHandover,
    DateTime? createdAt,
    DateTime? completedAt,
  }) = _BookTransactionImpl;

  factory BookTransaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return BookTransaction(
      id: jsonSerialization['id'] as int?,
      listingId: jsonSerialization['listingId'] as int,
      buyerId: jsonSerialization['buyerId'] as int,
      sellerId: jsonSerialization['sellerId'] as int,
      offerId: jsonSerialization['offerId'] as int?,
      transactionType: jsonSerialization['transactionType'] as String,
      status: jsonSerialization['status'] as String,
      agreedPrice: (jsonSerialization['agreedPrice'] as num?)?.toDouble(),
      exchangeNotes: jsonSerialization['exchangeNotes'] as String?,
      meetupLocation: jsonSerialization['meetupLocation'] as String?,
      buyerConfirmedHandover:
          jsonSerialization['buyerConfirmedHandover'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['buyerConfirmedHandover'],
            ),
      sellerConfirmedHandover:
          jsonSerialization['sellerConfirmedHandover'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['sellerConfirmedHandover'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int listingId;

  int buyerId;

  int sellerId;

  int? offerId;

  String transactionType;

  String status;

  double? agreedPrice;

  String? exchangeNotes;

  String? meetupLocation;

  bool buyerConfirmedHandover;

  bool sellerConfirmedHandover;

  DateTime createdAt;

  DateTime? completedAt;

  /// Returns a shallow copy of this [BookTransaction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  BookTransaction copyWith({
    int? id,
    int? listingId,
    int? buyerId,
    int? sellerId,
    int? offerId,
    String? transactionType,
    String? status,
    double? agreedPrice,
    String? exchangeNotes,
    String? meetupLocation,
    bool? buyerConfirmedHandover,
    bool? sellerConfirmedHandover,
    DateTime? createdAt,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BookTransaction',
      if (id != null) 'id': id,
      'listingId': listingId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      if (offerId != null) 'offerId': offerId,
      'transactionType': transactionType,
      'status': status,
      if (agreedPrice != null) 'agreedPrice': agreedPrice,
      if (exchangeNotes != null) 'exchangeNotes': exchangeNotes,
      if (meetupLocation != null) 'meetupLocation': meetupLocation,
      'buyerConfirmedHandover': buyerConfirmedHandover,
      'sellerConfirmedHandover': sellerConfirmedHandover,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BookTransactionImpl extends BookTransaction {
  _BookTransactionImpl({
    int? id,
    required int listingId,
    required int buyerId,
    required int sellerId,
    int? offerId,
    required String transactionType,
    required String status,
    double? agreedPrice,
    String? exchangeNotes,
    String? meetupLocation,
    bool? buyerConfirmedHandover,
    bool? sellerConfirmedHandover,
    DateTime? createdAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         listingId: listingId,
         buyerId: buyerId,
         sellerId: sellerId,
         offerId: offerId,
         transactionType: transactionType,
         status: status,
         agreedPrice: agreedPrice,
         exchangeNotes: exchangeNotes,
         meetupLocation: meetupLocation,
         buyerConfirmedHandover: buyerConfirmedHandover,
         sellerConfirmedHandover: sellerConfirmedHandover,
         createdAt: createdAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [BookTransaction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  BookTransaction copyWith({
    Object? id = _Undefined,
    int? listingId,
    int? buyerId,
    int? sellerId,
    Object? offerId = _Undefined,
    String? transactionType,
    String? status,
    Object? agreedPrice = _Undefined,
    Object? exchangeNotes = _Undefined,
    Object? meetupLocation = _Undefined,
    bool? buyerConfirmedHandover,
    bool? sellerConfirmedHandover,
    DateTime? createdAt,
    Object? completedAt = _Undefined,
  }) {
    return BookTransaction(
      id: id is int? ? id : this.id,
      listingId: listingId ?? this.listingId,
      buyerId: buyerId ?? this.buyerId,
      sellerId: sellerId ?? this.sellerId,
      offerId: offerId is int? ? offerId : this.offerId,
      transactionType: transactionType ?? this.transactionType,
      status: status ?? this.status,
      agreedPrice: agreedPrice is double? ? agreedPrice : this.agreedPrice,
      exchangeNotes: exchangeNotes is String?
          ? exchangeNotes
          : this.exchangeNotes,
      meetupLocation: meetupLocation is String?
          ? meetupLocation
          : this.meetupLocation,
      buyerConfirmedHandover:
          buyerConfirmedHandover ?? this.buyerConfirmedHandover,
      sellerConfirmedHandover:
          sellerConfirmedHandover ?? this.sellerConfirmedHandover,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt is DateTime? ? completedAt : this.completedAt,
    );
  }
}
