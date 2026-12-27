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

abstract class Listing implements _i1.SerializableModel {
  Listing._({
    this.id,
    required this.sellerId,
    required this.bookId,
    required this.title,
    required this.description,
    required this.transactionType,
    required this.condition,
    this.originalPrice,
    this.askingPrice,
    bool? isNegotiable,
    this.rentalRate,
    this.rentalDurationDays,
    this.securityDeposit,
    this.returnConditions,
    this.exchangePreferredBooks,
    this.exchangePreferredCategories,
    this.exchangeCashAdjustment,
    required this.collegeId,
    this.branch,
    this.semester,
    String? status,
    bool? isFeatured,
    int? viewCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isNegotiable = isNegotiable ?? true,
       status = status ?? 'available',
       isFeatured = isFeatured ?? false,
       viewCount = viewCount ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Listing({
    int? id,
    required int sellerId,
    required int bookId,
    required String title,
    required String description,
    required String transactionType,
    required String condition,
    double? originalPrice,
    double? askingPrice,
    bool? isNegotiable,
    double? rentalRate,
    int? rentalDurationDays,
    double? securityDeposit,
    String? returnConditions,
    String? exchangePreferredBooks,
    String? exchangePreferredCategories,
    double? exchangeCashAdjustment,
    required int collegeId,
    String? branch,
    int? semester,
    String? status,
    bool? isFeatured,
    int? viewCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ListingImpl;

  factory Listing.fromJson(Map<String, dynamic> jsonSerialization) {
    return Listing(
      id: jsonSerialization['id'] as int?,
      sellerId: jsonSerialization['sellerId'] as int,
      bookId: jsonSerialization['bookId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      transactionType: jsonSerialization['transactionType'] as String,
      condition: jsonSerialization['condition'] as String,
      originalPrice: (jsonSerialization['originalPrice'] as num?)?.toDouble(),
      askingPrice: (jsonSerialization['askingPrice'] as num?)?.toDouble(),
      isNegotiable: jsonSerialization['isNegotiable'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isNegotiable']),
      rentalRate: (jsonSerialization['rentalRate'] as num?)?.toDouble(),
      rentalDurationDays: jsonSerialization['rentalDurationDays'] as int?,
      securityDeposit: (jsonSerialization['securityDeposit'] as num?)
          ?.toDouble(),
      returnConditions: jsonSerialization['returnConditions'] as String?,
      exchangePreferredBooks:
          jsonSerialization['exchangePreferredBooks'] as String?,
      exchangePreferredCategories:
          jsonSerialization['exchangePreferredCategories'] as String?,
      exchangeCashAdjustment:
          (jsonSerialization['exchangeCashAdjustment'] as num?)?.toDouble(),
      collegeId: jsonSerialization['collegeId'] as int,
      branch: jsonSerialization['branch'] as String?,
      semester: jsonSerialization['semester'] as int?,
      status: jsonSerialization['status'] as String?,
      isFeatured: jsonSerialization['isFeatured'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isFeatured']),
      viewCount: jsonSerialization['viewCount'] as int?,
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

  int sellerId;

  int bookId;

  String title;

  String description;

  String transactionType;

  String condition;

  double? originalPrice;

  double? askingPrice;

  bool isNegotiable;

  double? rentalRate;

  int? rentalDurationDays;

  double? securityDeposit;

  String? returnConditions;

  String? exchangePreferredBooks;

  String? exchangePreferredCategories;

  double? exchangeCashAdjustment;

  int collegeId;

  String? branch;

  int? semester;

  String status;

  bool isFeatured;

  int viewCount;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Listing]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Listing copyWith({
    int? id,
    int? sellerId,
    int? bookId,
    String? title,
    String? description,
    String? transactionType,
    String? condition,
    double? originalPrice,
    double? askingPrice,
    bool? isNegotiable,
    double? rentalRate,
    int? rentalDurationDays,
    double? securityDeposit,
    String? returnConditions,
    String? exchangePreferredBooks,
    String? exchangePreferredCategories,
    double? exchangeCashAdjustment,
    int? collegeId,
    String? branch,
    int? semester,
    String? status,
    bool? isFeatured,
    int? viewCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Listing',
      if (id != null) 'id': id,
      'sellerId': sellerId,
      'bookId': bookId,
      'title': title,
      'description': description,
      'transactionType': transactionType,
      'condition': condition,
      if (originalPrice != null) 'originalPrice': originalPrice,
      if (askingPrice != null) 'askingPrice': askingPrice,
      'isNegotiable': isNegotiable,
      if (rentalRate != null) 'rentalRate': rentalRate,
      if (rentalDurationDays != null) 'rentalDurationDays': rentalDurationDays,
      if (securityDeposit != null) 'securityDeposit': securityDeposit,
      if (returnConditions != null) 'returnConditions': returnConditions,
      if (exchangePreferredBooks != null)
        'exchangePreferredBooks': exchangePreferredBooks,
      if (exchangePreferredCategories != null)
        'exchangePreferredCategories': exchangePreferredCategories,
      if (exchangeCashAdjustment != null)
        'exchangeCashAdjustment': exchangeCashAdjustment,
      'collegeId': collegeId,
      if (branch != null) 'branch': branch,
      if (semester != null) 'semester': semester,
      'status': status,
      'isFeatured': isFeatured,
      'viewCount': viewCount,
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

class _ListingImpl extends Listing {
  _ListingImpl({
    int? id,
    required int sellerId,
    required int bookId,
    required String title,
    required String description,
    required String transactionType,
    required String condition,
    double? originalPrice,
    double? askingPrice,
    bool? isNegotiable,
    double? rentalRate,
    int? rentalDurationDays,
    double? securityDeposit,
    String? returnConditions,
    String? exchangePreferredBooks,
    String? exchangePreferredCategories,
    double? exchangeCashAdjustment,
    required int collegeId,
    String? branch,
    int? semester,
    String? status,
    bool? isFeatured,
    int? viewCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         sellerId: sellerId,
         bookId: bookId,
         title: title,
         description: description,
         transactionType: transactionType,
         condition: condition,
         originalPrice: originalPrice,
         askingPrice: askingPrice,
         isNegotiable: isNegotiable,
         rentalRate: rentalRate,
         rentalDurationDays: rentalDurationDays,
         securityDeposit: securityDeposit,
         returnConditions: returnConditions,
         exchangePreferredBooks: exchangePreferredBooks,
         exchangePreferredCategories: exchangePreferredCategories,
         exchangeCashAdjustment: exchangeCashAdjustment,
         collegeId: collegeId,
         branch: branch,
         semester: semester,
         status: status,
         isFeatured: isFeatured,
         viewCount: viewCount,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Listing]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Listing copyWith({
    Object? id = _Undefined,
    int? sellerId,
    int? bookId,
    String? title,
    String? description,
    String? transactionType,
    String? condition,
    Object? originalPrice = _Undefined,
    Object? askingPrice = _Undefined,
    bool? isNegotiable,
    Object? rentalRate = _Undefined,
    Object? rentalDurationDays = _Undefined,
    Object? securityDeposit = _Undefined,
    Object? returnConditions = _Undefined,
    Object? exchangePreferredBooks = _Undefined,
    Object? exchangePreferredCategories = _Undefined,
    Object? exchangeCashAdjustment = _Undefined,
    int? collegeId,
    Object? branch = _Undefined,
    Object? semester = _Undefined,
    String? status,
    bool? isFeatured,
    int? viewCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Listing(
      id: id is int? ? id : this.id,
      sellerId: sellerId ?? this.sellerId,
      bookId: bookId ?? this.bookId,
      title: title ?? this.title,
      description: description ?? this.description,
      transactionType: transactionType ?? this.transactionType,
      condition: condition ?? this.condition,
      originalPrice: originalPrice is double?
          ? originalPrice
          : this.originalPrice,
      askingPrice: askingPrice is double? ? askingPrice : this.askingPrice,
      isNegotiable: isNegotiable ?? this.isNegotiable,
      rentalRate: rentalRate is double? ? rentalRate : this.rentalRate,
      rentalDurationDays: rentalDurationDays is int?
          ? rentalDurationDays
          : this.rentalDurationDays,
      securityDeposit: securityDeposit is double?
          ? securityDeposit
          : this.securityDeposit,
      returnConditions: returnConditions is String?
          ? returnConditions
          : this.returnConditions,
      exchangePreferredBooks: exchangePreferredBooks is String?
          ? exchangePreferredBooks
          : this.exchangePreferredBooks,
      exchangePreferredCategories: exchangePreferredCategories is String?
          ? exchangePreferredCategories
          : this.exchangePreferredCategories,
      exchangeCashAdjustment: exchangeCashAdjustment is double?
          ? exchangeCashAdjustment
          : this.exchangeCashAdjustment,
      collegeId: collegeId ?? this.collegeId,
      branch: branch is String? ? branch : this.branch,
      semester: semester is int? ? semester : this.semester,
      status: status ?? this.status,
      isFeatured: isFeatured ?? this.isFeatured,
      viewCount: viewCount ?? this.viewCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
