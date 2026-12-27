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

abstract class ListingInput
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ListingInput._({
    required this.title,
    required this.author,
    this.isbn,
    this.edition,
    required this.category,
    this.subject,
    required this.description,
    required this.transactionType,
    required this.condition,
    this.originalPrice,
    this.askingPrice,
    required this.isNegotiable,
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
    required this.imageUrls,
    required this.storagePaths,
  });

  factory ListingInput({
    required String title,
    required String author,
    String? isbn,
    String? edition,
    required String category,
    String? subject,
    required String description,
    required String transactionType,
    required String condition,
    double? originalPrice,
    double? askingPrice,
    required bool isNegotiable,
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
    required List<String> imageUrls,
    required List<String> storagePaths,
  }) = _ListingInputImpl;

  factory ListingInput.fromJson(Map<String, dynamic> jsonSerialization) {
    return ListingInput(
      title: jsonSerialization['title'] as String,
      author: jsonSerialization['author'] as String,
      isbn: jsonSerialization['isbn'] as String?,
      edition: jsonSerialization['edition'] as String?,
      category: jsonSerialization['category'] as String,
      subject: jsonSerialization['subject'] as String?,
      description: jsonSerialization['description'] as String,
      transactionType: jsonSerialization['transactionType'] as String,
      condition: jsonSerialization['condition'] as String,
      originalPrice: (jsonSerialization['originalPrice'] as num?)?.toDouble(),
      askingPrice: (jsonSerialization['askingPrice'] as num?)?.toDouble(),
      isNegotiable: _i1.BoolJsonExtension.fromJson(
        jsonSerialization['isNegotiable'],
      ),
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
      imageUrls: _i2.Protocol().deserialize<List<String>>(
        jsonSerialization['imageUrls'],
      ),
      storagePaths: _i2.Protocol().deserialize<List<String>>(
        jsonSerialization['storagePaths'],
      ),
    );
  }

  String title;

  String author;

  String? isbn;

  String? edition;

  String category;

  String? subject;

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

  List<String> imageUrls;

  List<String> storagePaths;

  /// Returns a shallow copy of this [ListingInput]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ListingInput copyWith({
    String? title,
    String? author,
    String? isbn,
    String? edition,
    String? category,
    String? subject,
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
    List<String>? imageUrls,
    List<String>? storagePaths,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ListingInput',
      'title': title,
      'author': author,
      if (isbn != null) 'isbn': isbn,
      if (edition != null) 'edition': edition,
      'category': category,
      if (subject != null) 'subject': subject,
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
      'imageUrls': imageUrls.toJson(),
      'storagePaths': storagePaths.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ListingInput',
      'title': title,
      'author': author,
      if (isbn != null) 'isbn': isbn,
      if (edition != null) 'edition': edition,
      'category': category,
      if (subject != null) 'subject': subject,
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
      'imageUrls': imageUrls.toJson(),
      'storagePaths': storagePaths.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ListingInputImpl extends ListingInput {
  _ListingInputImpl({
    required String title,
    required String author,
    String? isbn,
    String? edition,
    required String category,
    String? subject,
    required String description,
    required String transactionType,
    required String condition,
    double? originalPrice,
    double? askingPrice,
    required bool isNegotiable,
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
    required List<String> imageUrls,
    required List<String> storagePaths,
  }) : super._(
         title: title,
         author: author,
         isbn: isbn,
         edition: edition,
         category: category,
         subject: subject,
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
         imageUrls: imageUrls,
         storagePaths: storagePaths,
       );

  /// Returns a shallow copy of this [ListingInput]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ListingInput copyWith({
    String? title,
    String? author,
    Object? isbn = _Undefined,
    Object? edition = _Undefined,
    String? category,
    Object? subject = _Undefined,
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
    List<String>? imageUrls,
    List<String>? storagePaths,
  }) {
    return ListingInput(
      title: title ?? this.title,
      author: author ?? this.author,
      isbn: isbn is String? ? isbn : this.isbn,
      edition: edition is String? ? edition : this.edition,
      category: category ?? this.category,
      subject: subject is String? ? subject : this.subject,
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
      imageUrls: imageUrls ?? this.imageUrls.map((e0) => e0).toList(),
      storagePaths: storagePaths ?? this.storagePaths.map((e0) => e0).toList(),
    );
  }
}
