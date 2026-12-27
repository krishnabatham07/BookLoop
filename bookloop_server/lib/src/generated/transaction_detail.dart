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
import 'book_transaction.dart' as _i2;
import 'listing.dart' as _i3;
import 'book.dart' as _i4;
import 'user_profile.dart' as _i5;
import 'rental_record.dart' as _i6;
import 'package:bookloop_server/src/generated/protocol.dart' as _i7;

abstract class TransactionDetail
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  TransactionDetail._({
    required this.transaction,
    required this.listing,
    required this.book,
    this.listingImageUrl,
    required this.buyer,
    required this.seller,
    this.rentalRecord,
    required this.hasReviewed,
  });

  factory TransactionDetail({
    required _i2.BookTransaction transaction,
    required _i3.Listing listing,
    required _i4.Book book,
    String? listingImageUrl,
    required _i5.UserProfile buyer,
    required _i5.UserProfile seller,
    _i6.RentalRecord? rentalRecord,
    required bool hasReviewed,
  }) = _TransactionDetailImpl;

  factory TransactionDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return TransactionDetail(
      transaction: _i7.Protocol().deserialize<_i2.BookTransaction>(
        jsonSerialization['transaction'],
      ),
      listing: _i7.Protocol().deserialize<_i3.Listing>(
        jsonSerialization['listing'],
      ),
      book: _i7.Protocol().deserialize<_i4.Book>(jsonSerialization['book']),
      listingImageUrl: jsonSerialization['listingImageUrl'] as String?,
      buyer: _i7.Protocol().deserialize<_i5.UserProfile>(
        jsonSerialization['buyer'],
      ),
      seller: _i7.Protocol().deserialize<_i5.UserProfile>(
        jsonSerialization['seller'],
      ),
      rentalRecord: jsonSerialization['rentalRecord'] == null
          ? null
          : _i7.Protocol().deserialize<_i6.RentalRecord>(
              jsonSerialization['rentalRecord'],
            ),
      hasReviewed: _i1.BoolJsonExtension.fromJson(
        jsonSerialization['hasReviewed'],
      ),
    );
  }

  _i2.BookTransaction transaction;

  _i3.Listing listing;

  _i4.Book book;

  String? listingImageUrl;

  _i5.UserProfile buyer;

  _i5.UserProfile seller;

  _i6.RentalRecord? rentalRecord;

  bool hasReviewed;

  /// Returns a shallow copy of this [TransactionDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  TransactionDetail copyWith({
    _i2.BookTransaction? transaction,
    _i3.Listing? listing,
    _i4.Book? book,
    String? listingImageUrl,
    _i5.UserProfile? buyer,
    _i5.UserProfile? seller,
    _i6.RentalRecord? rentalRecord,
    bool? hasReviewed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TransactionDetail',
      'transaction': transaction.toJson(),
      'listing': listing.toJson(),
      'book': book.toJson(),
      if (listingImageUrl != null) 'listingImageUrl': listingImageUrl,
      'buyer': buyer.toJson(),
      'seller': seller.toJson(),
      if (rentalRecord != null) 'rentalRecord': rentalRecord?.toJson(),
      'hasReviewed': hasReviewed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TransactionDetail',
      'transaction': transaction.toJsonForProtocol(),
      'listing': listing.toJsonForProtocol(),
      'book': book.toJsonForProtocol(),
      if (listingImageUrl != null) 'listingImageUrl': listingImageUrl,
      'buyer': buyer.toJsonForProtocol(),
      'seller': seller.toJsonForProtocol(),
      if (rentalRecord != null)
        'rentalRecord': rentalRecord?.toJsonForProtocol(),
      'hasReviewed': hasReviewed,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TransactionDetailImpl extends TransactionDetail {
  _TransactionDetailImpl({
    required _i2.BookTransaction transaction,
    required _i3.Listing listing,
    required _i4.Book book,
    String? listingImageUrl,
    required _i5.UserProfile buyer,
    required _i5.UserProfile seller,
    _i6.RentalRecord? rentalRecord,
    required bool hasReviewed,
  }) : super._(
         transaction: transaction,
         listing: listing,
         book: book,
         listingImageUrl: listingImageUrl,
         buyer: buyer,
         seller: seller,
         rentalRecord: rentalRecord,
         hasReviewed: hasReviewed,
       );

  /// Returns a shallow copy of this [TransactionDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  TransactionDetail copyWith({
    _i2.BookTransaction? transaction,
    _i3.Listing? listing,
    _i4.Book? book,
    Object? listingImageUrl = _Undefined,
    _i5.UserProfile? buyer,
    _i5.UserProfile? seller,
    Object? rentalRecord = _Undefined,
    bool? hasReviewed,
  }) {
    return TransactionDetail(
      transaction: transaction ?? this.transaction.copyWith(),
      listing: listing ?? this.listing.copyWith(),
      book: book ?? this.book.copyWith(),
      listingImageUrl: listingImageUrl is String?
          ? listingImageUrl
          : this.listingImageUrl,
      buyer: buyer ?? this.buyer.copyWith(),
      seller: seller ?? this.seller.copyWith(),
      rentalRecord: rentalRecord is _i6.RentalRecord?
          ? rentalRecord
          : this.rentalRecord?.copyWith(),
      hasReviewed: hasReviewed ?? this.hasReviewed,
    );
  }
}
