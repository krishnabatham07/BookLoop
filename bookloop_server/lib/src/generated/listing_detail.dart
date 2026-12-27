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
import 'listing.dart' as _i2;
import 'book.dart' as _i3;
import 'listing_image.dart' as _i4;
import 'user_profile.dart' as _i5;
import 'college.dart' as _i6;
import 'package:bookloop_server/src/generated/protocol.dart' as _i7;

abstract class ListingDetail
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ListingDetail._({
    required this.listing,
    required this.book,
    required this.images,
    required this.seller,
    required this.college,
    required this.isFavourite,
    required this.sellerAverageRating,
    required this.sellerReviewCount,
  });

  factory ListingDetail({
    required _i2.Listing listing,
    required _i3.Book book,
    required List<_i4.ListingImage> images,
    required _i5.UserProfile seller,
    required _i6.College college,
    required bool isFavourite,
    required double sellerAverageRating,
    required int sellerReviewCount,
  }) = _ListingDetailImpl;

  factory ListingDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return ListingDetail(
      listing: _i7.Protocol().deserialize<_i2.Listing>(
        jsonSerialization['listing'],
      ),
      book: _i7.Protocol().deserialize<_i3.Book>(jsonSerialization['book']),
      images: _i7.Protocol().deserialize<List<_i4.ListingImage>>(
        jsonSerialization['images'],
      ),
      seller: _i7.Protocol().deserialize<_i5.UserProfile>(
        jsonSerialization['seller'],
      ),
      college: _i7.Protocol().deserialize<_i6.College>(
        jsonSerialization['college'],
      ),
      isFavourite: _i1.BoolJsonExtension.fromJson(
        jsonSerialization['isFavourite'],
      ),
      sellerAverageRating: (jsonSerialization['sellerAverageRating'] as num)
          .toDouble(),
      sellerReviewCount: jsonSerialization['sellerReviewCount'] as int,
    );
  }

  _i2.Listing listing;

  _i3.Book book;

  List<_i4.ListingImage> images;

  _i5.UserProfile seller;

  _i6.College college;

  bool isFavourite;

  double sellerAverageRating;

  int sellerReviewCount;

  /// Returns a shallow copy of this [ListingDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ListingDetail copyWith({
    _i2.Listing? listing,
    _i3.Book? book,
    List<_i4.ListingImage>? images,
    _i5.UserProfile? seller,
    _i6.College? college,
    bool? isFavourite,
    double? sellerAverageRating,
    int? sellerReviewCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ListingDetail',
      'listing': listing.toJson(),
      'book': book.toJson(),
      'images': images.toJson(valueToJson: (v) => v.toJson()),
      'seller': seller.toJson(),
      'college': college.toJson(),
      'isFavourite': isFavourite,
      'sellerAverageRating': sellerAverageRating,
      'sellerReviewCount': sellerReviewCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ListingDetail',
      'listing': listing.toJsonForProtocol(),
      'book': book.toJsonForProtocol(),
      'images': images.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'seller': seller.toJsonForProtocol(),
      'college': college.toJsonForProtocol(),
      'isFavourite': isFavourite,
      'sellerAverageRating': sellerAverageRating,
      'sellerReviewCount': sellerReviewCount,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _ListingDetailImpl extends ListingDetail {
  _ListingDetailImpl({
    required _i2.Listing listing,
    required _i3.Book book,
    required List<_i4.ListingImage> images,
    required _i5.UserProfile seller,
    required _i6.College college,
    required bool isFavourite,
    required double sellerAverageRating,
    required int sellerReviewCount,
  }) : super._(
         listing: listing,
         book: book,
         images: images,
         seller: seller,
         college: college,
         isFavourite: isFavourite,
         sellerAverageRating: sellerAverageRating,
         sellerReviewCount: sellerReviewCount,
       );

  /// Returns a shallow copy of this [ListingDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ListingDetail copyWith({
    _i2.Listing? listing,
    _i3.Book? book,
    List<_i4.ListingImage>? images,
    _i5.UserProfile? seller,
    _i6.College? college,
    bool? isFavourite,
    double? sellerAverageRating,
    int? sellerReviewCount,
  }) {
    return ListingDetail(
      listing: listing ?? this.listing.copyWith(),
      book: book ?? this.book.copyWith(),
      images: images ?? this.images.map((e0) => e0.copyWith()).toList(),
      seller: seller ?? this.seller.copyWith(),
      college: college ?? this.college.copyWith(),
      isFavourite: isFavourite ?? this.isFavourite,
      sellerAverageRating: sellerAverageRating ?? this.sellerAverageRating,
      sellerReviewCount: sellerReviewCount ?? this.sellerReviewCount,
    );
  }
}
