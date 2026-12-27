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
import 'package:bookloop_server/src/generated/protocol.dart' as _i2;

abstract class SearchFiltersMeta
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SearchFiltersMeta._({
    required this.categories,
    required this.branches,
    required this.semesters,
    required this.conditions,
    required this.transactionTypes,
    required this.minPrice,
    required this.maxPrice,
  });

  factory SearchFiltersMeta({
    required List<String> categories,
    required List<String> branches,
    required List<int> semesters,
    required List<String> conditions,
    required List<String> transactionTypes,
    required double minPrice,
    required double maxPrice,
  }) = _SearchFiltersMetaImpl;

  factory SearchFiltersMeta.fromJson(Map<String, dynamic> jsonSerialization) {
    return SearchFiltersMeta(
      categories: _i2.Protocol().deserialize<List<String>>(
        jsonSerialization['categories'],
      ),
      branches: _i2.Protocol().deserialize<List<String>>(
        jsonSerialization['branches'],
      ),
      semesters: _i2.Protocol().deserialize<List<int>>(
        jsonSerialization['semesters'],
      ),
      conditions: _i2.Protocol().deserialize<List<String>>(
        jsonSerialization['conditions'],
      ),
      transactionTypes: _i2.Protocol().deserialize<List<String>>(
        jsonSerialization['transactionTypes'],
      ),
      minPrice: (jsonSerialization['minPrice'] as num).toDouble(),
      maxPrice: (jsonSerialization['maxPrice'] as num).toDouble(),
    );
  }

  List<String> categories;

  List<String> branches;

  List<int> semesters;

  List<String> conditions;

  List<String> transactionTypes;

  double minPrice;

  double maxPrice;

  /// Returns a shallow copy of this [SearchFiltersMeta]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SearchFiltersMeta copyWith({
    List<String>? categories,
    List<String>? branches,
    List<int>? semesters,
    List<String>? conditions,
    List<String>? transactionTypes,
    double? minPrice,
    double? maxPrice,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SearchFiltersMeta',
      'categories': categories.toJson(),
      'branches': branches.toJson(),
      'semesters': semesters.toJson(),
      'conditions': conditions.toJson(),
      'transactionTypes': transactionTypes.toJson(),
      'minPrice': minPrice,
      'maxPrice': maxPrice,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SearchFiltersMeta',
      'categories': categories.toJson(),
      'branches': branches.toJson(),
      'semesters': semesters.toJson(),
      'conditions': conditions.toJson(),
      'transactionTypes': transactionTypes.toJson(),
      'minPrice': minPrice,
      'maxPrice': maxPrice,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SearchFiltersMetaImpl extends SearchFiltersMeta {
  _SearchFiltersMetaImpl({
    required List<String> categories,
    required List<String> branches,
    required List<int> semesters,
    required List<String> conditions,
    required List<String> transactionTypes,
    required double minPrice,
    required double maxPrice,
  }) : super._(
         categories: categories,
         branches: branches,
         semesters: semesters,
         conditions: conditions,
         transactionTypes: transactionTypes,
         minPrice: minPrice,
         maxPrice: maxPrice,
       );

  /// Returns a shallow copy of this [SearchFiltersMeta]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SearchFiltersMeta copyWith({
    List<String>? categories,
    List<String>? branches,
    List<int>? semesters,
    List<String>? conditions,
    List<String>? transactionTypes,
    double? minPrice,
    double? maxPrice,
  }) {
    return SearchFiltersMeta(
      categories: categories ?? this.categories.map((e0) => e0).toList(),
      branches: branches ?? this.branches.map((e0) => e0).toList(),
      semesters: semesters ?? this.semesters.map((e0) => e0).toList(),
      conditions: conditions ?? this.conditions.map((e0) => e0).toList(),
      transactionTypes:
          transactionTypes ?? this.transactionTypes.map((e0) => e0).toList(),
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
    );
  }
}
