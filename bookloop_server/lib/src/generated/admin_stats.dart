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

abstract class AdminStats
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  AdminStats._({
    required this.totalUsers,
    required this.verifiedUsers,
    required this.pendingVerifications,
    required this.totalListings,
    required this.activeListings,
    required this.openReports,
    required this.completedTransactions,
    required this.activeColleges,
  });

  factory AdminStats({
    required int totalUsers,
    required int verifiedUsers,
    required int pendingVerifications,
    required int totalListings,
    required int activeListings,
    required int openReports,
    required int completedTransactions,
    required int activeColleges,
  }) = _AdminStatsImpl;

  factory AdminStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminStats(
      totalUsers: jsonSerialization['totalUsers'] as int,
      verifiedUsers: jsonSerialization['verifiedUsers'] as int,
      pendingVerifications: jsonSerialization['pendingVerifications'] as int,
      totalListings: jsonSerialization['totalListings'] as int,
      activeListings: jsonSerialization['activeListings'] as int,
      openReports: jsonSerialization['openReports'] as int,
      completedTransactions: jsonSerialization['completedTransactions'] as int,
      activeColleges: jsonSerialization['activeColleges'] as int,
    );
  }

  int totalUsers;

  int verifiedUsers;

  int pendingVerifications;

  int totalListings;

  int activeListings;

  int openReports;

  int completedTransactions;

  int activeColleges;

  /// Returns a shallow copy of this [AdminStats]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AdminStats copyWith({
    int? totalUsers,
    int? verifiedUsers,
    int? pendingVerifications,
    int? totalListings,
    int? activeListings,
    int? openReports,
    int? completedTransactions,
    int? activeColleges,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminStats',
      'totalUsers': totalUsers,
      'verifiedUsers': verifiedUsers,
      'pendingVerifications': pendingVerifications,
      'totalListings': totalListings,
      'activeListings': activeListings,
      'openReports': openReports,
      'completedTransactions': completedTransactions,
      'activeColleges': activeColleges,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminStats',
      'totalUsers': totalUsers,
      'verifiedUsers': verifiedUsers,
      'pendingVerifications': pendingVerifications,
      'totalListings': totalListings,
      'activeListings': activeListings,
      'openReports': openReports,
      'completedTransactions': completedTransactions,
      'activeColleges': activeColleges,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _AdminStatsImpl extends AdminStats {
  _AdminStatsImpl({
    required int totalUsers,
    required int verifiedUsers,
    required int pendingVerifications,
    required int totalListings,
    required int activeListings,
    required int openReports,
    required int completedTransactions,
    required int activeColleges,
  }) : super._(
         totalUsers: totalUsers,
         verifiedUsers: verifiedUsers,
         pendingVerifications: pendingVerifications,
         totalListings: totalListings,
         activeListings: activeListings,
         openReports: openReports,
         completedTransactions: completedTransactions,
         activeColleges: activeColleges,
       );

  /// Returns a shallow copy of this [AdminStats]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AdminStats copyWith({
    int? totalUsers,
    int? verifiedUsers,
    int? pendingVerifications,
    int? totalListings,
    int? activeListings,
    int? openReports,
    int? completedTransactions,
    int? activeColleges,
  }) {
    return AdminStats(
      totalUsers: totalUsers ?? this.totalUsers,
      verifiedUsers: verifiedUsers ?? this.verifiedUsers,
      pendingVerifications: pendingVerifications ?? this.pendingVerifications,
      totalListings: totalListings ?? this.totalListings,
      activeListings: activeListings ?? this.activeListings,
      openReports: openReports ?? this.openReports,
      completedTransactions:
          completedTransactions ?? this.completedTransactions,
      activeColleges: activeColleges ?? this.activeColleges,
    );
  }
}
