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
import 'offer.dart' as _i2;
import 'listing.dart' as _i3;
import 'user_profile.dart' as _i4;
import 'package:bookloop_server/src/generated/protocol.dart' as _i5;

abstract class OfferDetail
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  OfferDetail._({
    required this.offer,
    required this.listing,
    this.listingImageUrl,
    required this.buyer,
    required this.seller,
  });

  factory OfferDetail({
    required _i2.Offer offer,
    required _i3.Listing listing,
    String? listingImageUrl,
    required _i4.UserProfile buyer,
    required _i4.UserProfile seller,
  }) = _OfferDetailImpl;

  factory OfferDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return OfferDetail(
      offer: _i5.Protocol().deserialize<_i2.Offer>(jsonSerialization['offer']),
      listing: _i5.Protocol().deserialize<_i3.Listing>(
        jsonSerialization['listing'],
      ),
      listingImageUrl: jsonSerialization['listingImageUrl'] as String?,
      buyer: _i5.Protocol().deserialize<_i4.UserProfile>(
        jsonSerialization['buyer'],
      ),
      seller: _i5.Protocol().deserialize<_i4.UserProfile>(
        jsonSerialization['seller'],
      ),
    );
  }

  _i2.Offer offer;

  _i3.Listing listing;

  String? listingImageUrl;

  _i4.UserProfile buyer;

  _i4.UserProfile seller;

  /// Returns a shallow copy of this [OfferDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  OfferDetail copyWith({
    _i2.Offer? offer,
    _i3.Listing? listing,
    String? listingImageUrl,
    _i4.UserProfile? buyer,
    _i4.UserProfile? seller,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OfferDetail',
      'offer': offer.toJson(),
      'listing': listing.toJson(),
      if (listingImageUrl != null) 'listingImageUrl': listingImageUrl,
      'buyer': buyer.toJson(),
      'seller': seller.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OfferDetail',
      'offer': offer.toJsonForProtocol(),
      'listing': listing.toJsonForProtocol(),
      if (listingImageUrl != null) 'listingImageUrl': listingImageUrl,
      'buyer': buyer.toJsonForProtocol(),
      'seller': seller.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OfferDetailImpl extends OfferDetail {
  _OfferDetailImpl({
    required _i2.Offer offer,
    required _i3.Listing listing,
    String? listingImageUrl,
    required _i4.UserProfile buyer,
    required _i4.UserProfile seller,
  }) : super._(
         offer: offer,
         listing: listing,
         listingImageUrl: listingImageUrl,
         buyer: buyer,
         seller: seller,
       );

  /// Returns a shallow copy of this [OfferDetail]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  OfferDetail copyWith({
    _i2.Offer? offer,
    _i3.Listing? listing,
    Object? listingImageUrl = _Undefined,
    _i4.UserProfile? buyer,
    _i4.UserProfile? seller,
  }) {
    return OfferDetail(
      offer: offer ?? this.offer.copyWith(),
      listing: listing ?? this.listing.copyWith(),
      listingImageUrl: listingImageUrl is String?
          ? listingImageUrl
          : this.listingImageUrl,
      buyer: buyer ?? this.buyer.copyWith(),
      seller: seller ?? this.seller.copyWith(),
    );
  }
}
