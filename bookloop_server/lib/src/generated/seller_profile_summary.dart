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
import 'user_profile.dart' as _i2;
import 'college.dart' as _i3;
import 'listing_detail.dart' as _i4;
import 'package:bookloop_server/src/generated/protocol.dart' as _i5;

abstract class SellerProfileSummary
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SellerProfileSummary._({
    required this.profile,
    this.college,
    required this.averageRating,
    required this.reviewCount,
    required this.activeListingsCount,
    required this.completedDealsCount,
    required this.listings,
  });

  factory SellerProfileSummary({
    required _i2.UserProfile profile,
    _i3.College? college,
    required double averageRating,
    required int reviewCount,
    required int activeListingsCount,
    required int completedDealsCount,
    required List<_i4.ListingDetail> listings,
  }) = _SellerProfileSummaryImpl;

  factory SellerProfileSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return SellerProfileSummary(
      profile: _i5.Protocol().deserialize<_i2.UserProfile>(
        jsonSerialization['profile'],
      ),
      college: jsonSerialization['college'] == null
          ? null
          : _i5.Protocol().deserialize<_i3.College>(
              jsonSerialization['college'],
            ),
      averageRating: (jsonSerialization['averageRating'] as num).toDouble(),
      reviewCount: jsonSerialization['reviewCount'] as int,
      activeListingsCount: jsonSerialization['activeListingsCount'] as int,
      completedDealsCount: jsonSerialization['completedDealsCount'] as int,
      listings: _i5.Protocol().deserialize<List<_i4.ListingDetail>>(
        jsonSerialization['listings'],
      ),
    );
  }

  _i2.UserProfile profile;

  _i3.College? college;

  double averageRating;

  int reviewCount;

  int activeListingsCount;

  int completedDealsCount;

  List<_i4.ListingDetail> listings;

  /// Returns a shallow copy of this [SellerProfileSummary]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SellerProfileSummary copyWith({
    _i2.UserProfile? profile,
    _i3.College? college,
    double? averageRating,
    int? reviewCount,
    int? activeListingsCount,
    int? completedDealsCount,
    List<_i4.ListingDetail>? listings,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SellerProfileSummary',
      'profile': profile.toJson(),
      if (college != null) 'college': college?.toJson(),
      'averageRating': averageRating,
      'reviewCount': reviewCount,
      'activeListingsCount': activeListingsCount,
      'completedDealsCount': completedDealsCount,
      'listings': listings.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SellerProfileSummary',
      'profile': profile.toJsonForProtocol(),
      if (college != null) 'college': college?.toJsonForProtocol(),
      'averageRating': averageRating,
      'reviewCount': reviewCount,
      'activeListingsCount': activeListingsCount,
      'completedDealsCount': completedDealsCount,
      'listings': listings.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SellerProfileSummaryImpl extends SellerProfileSummary {
  _SellerProfileSummaryImpl({
    required _i2.UserProfile profile,
    _i3.College? college,
    required double averageRating,
    required int reviewCount,
    required int activeListingsCount,
    required int completedDealsCount,
    required List<_i4.ListingDetail> listings,
  }) : super._(
         profile: profile,
         college: college,
         averageRating: averageRating,
         reviewCount: reviewCount,
         activeListingsCount: activeListingsCount,
         completedDealsCount: completedDealsCount,
         listings: listings,
       );

  /// Returns a shallow copy of this [SellerProfileSummary]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SellerProfileSummary copyWith({
    _i2.UserProfile? profile,
    Object? college = _Undefined,
    double? averageRating,
    int? reviewCount,
    int? activeListingsCount,
    int? completedDealsCount,
    List<_i4.ListingDetail>? listings,
  }) {
    return SellerProfileSummary(
      profile: profile ?? this.profile.copyWith(),
      college: college is _i3.College? ? college : this.college?.copyWith(),
      averageRating: averageRating ?? this.averageRating,
      reviewCount: reviewCount ?? this.reviewCount,
      activeListingsCount: activeListingsCount ?? this.activeListingsCount,
      completedDealsCount: completedDealsCount ?? this.completedDealsCount,
      listings: listings ?? this.listings.map((e0) => e0.copyWith()).toList(),
    );
  }
}
