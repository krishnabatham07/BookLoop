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

abstract class Listing
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = ListingTable();

  static const db = ListingRepository._();

  @override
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

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static ListingInclude include() {
    return ListingInclude._();
  }

  static ListingIncludeList includeList({
    _i1.WhereExpressionBuilder<ListingTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ListingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ListingTable>? orderByList,
    ListingInclude? include,
  }) {
    return ListingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Listing.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Listing.t),
      include: include,
    );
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

class ListingUpdateTable extends _i1.UpdateTable<ListingTable> {
  ListingUpdateTable(super.table);

  _i1.ColumnValue<int, int> sellerId(int value) => _i1.ColumnValue(
    table.sellerId,
    value,
  );

  _i1.ColumnValue<int, int> bookId(int value) => _i1.ColumnValue(
    table.bookId,
    value,
  );

  _i1.ColumnValue<String, String> title(String value) => _i1.ColumnValue(
    table.title,
    value,
  );

  _i1.ColumnValue<String, String> description(String value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<String, String> transactionType(String value) =>
      _i1.ColumnValue(
        table.transactionType,
        value,
      );

  _i1.ColumnValue<String, String> condition(String value) => _i1.ColumnValue(
    table.condition,
    value,
  );

  _i1.ColumnValue<double, double> originalPrice(double? value) =>
      _i1.ColumnValue(
        table.originalPrice,
        value,
      );

  _i1.ColumnValue<double, double> askingPrice(double? value) => _i1.ColumnValue(
    table.askingPrice,
    value,
  );

  _i1.ColumnValue<bool, bool> isNegotiable(bool value) => _i1.ColumnValue(
    table.isNegotiable,
    value,
  );

  _i1.ColumnValue<double, double> rentalRate(double? value) => _i1.ColumnValue(
    table.rentalRate,
    value,
  );

  _i1.ColumnValue<int, int> rentalDurationDays(int? value) => _i1.ColumnValue(
    table.rentalDurationDays,
    value,
  );

  _i1.ColumnValue<double, double> securityDeposit(double? value) =>
      _i1.ColumnValue(
        table.securityDeposit,
        value,
      );

  _i1.ColumnValue<String, String> returnConditions(String? value) =>
      _i1.ColumnValue(
        table.returnConditions,
        value,
      );

  _i1.ColumnValue<String, String> exchangePreferredBooks(String? value) =>
      _i1.ColumnValue(
        table.exchangePreferredBooks,
        value,
      );

  _i1.ColumnValue<String, String> exchangePreferredCategories(String? value) =>
      _i1.ColumnValue(
        table.exchangePreferredCategories,
        value,
      );

  _i1.ColumnValue<double, double> exchangeCashAdjustment(double? value) =>
      _i1.ColumnValue(
        table.exchangeCashAdjustment,
        value,
      );

  _i1.ColumnValue<int, int> collegeId(int value) => _i1.ColumnValue(
    table.collegeId,
    value,
  );

  _i1.ColumnValue<String, String> branch(String? value) => _i1.ColumnValue(
    table.branch,
    value,
  );

  _i1.ColumnValue<int, int> semester(int? value) => _i1.ColumnValue(
    table.semester,
    value,
  );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<bool, bool> isFeatured(bool value) => _i1.ColumnValue(
    table.isFeatured,
    value,
  );

  _i1.ColumnValue<int, int> viewCount(int value) => _i1.ColumnValue(
    table.viewCount,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );
}

class ListingTable extends _i1.Table<int?> {
  ListingTable({super.tableRelation}) : super(tableName: 'listing') {
    updateTable = ListingUpdateTable(this);
    sellerId = _i1.ColumnInt(
      'sellerId',
      this,
    );
    bookId = _i1.ColumnInt(
      'bookId',
      this,
    );
    title = _i1.ColumnString(
      'title',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    transactionType = _i1.ColumnString(
      'transactionType',
      this,
    );
    condition = _i1.ColumnString(
      'condition',
      this,
    );
    originalPrice = _i1.ColumnDouble(
      'originalPrice',
      this,
    );
    askingPrice = _i1.ColumnDouble(
      'askingPrice',
      this,
    );
    isNegotiable = _i1.ColumnBool(
      'isNegotiable',
      this,
      hasDefault: true,
    );
    rentalRate = _i1.ColumnDouble(
      'rentalRate',
      this,
    );
    rentalDurationDays = _i1.ColumnInt(
      'rentalDurationDays',
      this,
    );
    securityDeposit = _i1.ColumnDouble(
      'securityDeposit',
      this,
    );
    returnConditions = _i1.ColumnString(
      'returnConditions',
      this,
    );
    exchangePreferredBooks = _i1.ColumnString(
      'exchangePreferredBooks',
      this,
    );
    exchangePreferredCategories = _i1.ColumnString(
      'exchangePreferredCategories',
      this,
    );
    exchangeCashAdjustment = _i1.ColumnDouble(
      'exchangeCashAdjustment',
      this,
    );
    collegeId = _i1.ColumnInt(
      'collegeId',
      this,
    );
    branch = _i1.ColumnString(
      'branch',
      this,
    );
    semester = _i1.ColumnInt(
      'semester',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    isFeatured = _i1.ColumnBool(
      'isFeatured',
      this,
      hasDefault: true,
    );
    viewCount = _i1.ColumnInt(
      'viewCount',
      this,
      hasDefault: true,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final ListingUpdateTable updateTable;

  late final _i1.ColumnInt sellerId;

  late final _i1.ColumnInt bookId;

  late final _i1.ColumnString title;

  late final _i1.ColumnString description;

  late final _i1.ColumnString transactionType;

  late final _i1.ColumnString condition;

  late final _i1.ColumnDouble originalPrice;

  late final _i1.ColumnDouble askingPrice;

  late final _i1.ColumnBool isNegotiable;

  late final _i1.ColumnDouble rentalRate;

  late final _i1.ColumnInt rentalDurationDays;

  late final _i1.ColumnDouble securityDeposit;

  late final _i1.ColumnString returnConditions;

  late final _i1.ColumnString exchangePreferredBooks;

  late final _i1.ColumnString exchangePreferredCategories;

  late final _i1.ColumnDouble exchangeCashAdjustment;

  late final _i1.ColumnInt collegeId;

  late final _i1.ColumnString branch;

  late final _i1.ColumnInt semester;

  late final _i1.ColumnString status;

  late final _i1.ColumnBool isFeatured;

  late final _i1.ColumnInt viewCount;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    sellerId,
    bookId,
    title,
    description,
    transactionType,
    condition,
    originalPrice,
    askingPrice,
    isNegotiable,
    rentalRate,
    rentalDurationDays,
    securityDeposit,
    returnConditions,
    exchangePreferredBooks,
    exchangePreferredCategories,
    exchangeCashAdjustment,
    collegeId,
    branch,
    semester,
    status,
    isFeatured,
    viewCount,
    createdAt,
    updatedAt,
  ];
}

class ListingInclude extends _i1.IncludeObject {
  ListingInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Listing.t;
}

class ListingIncludeList extends _i1.IncludeList {
  ListingIncludeList._({
    _i1.WhereExpressionBuilder<ListingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Listing.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Listing.t;
}

class ListingRepository {
  const ListingRepository._();

  /// Returns a list of [Listing]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Listing>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ListingTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ListingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ListingTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Listing>(
      where: where?.call(Listing.t),
      orderBy: orderBy?.call(Listing.t),
      orderByList: orderByList?.call(Listing.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Listing] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Listing?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ListingTable>? where,
    int? offset,
    _i1.OrderByBuilder<ListingTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ListingTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Listing>(
      where: where?.call(Listing.t),
      orderBy: orderBy?.call(Listing.t),
      orderByList: orderByList?.call(Listing.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Listing] by its [id] or null if no such row exists.
  Future<Listing?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Listing>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Listing]s in the list and returns the inserted rows.
  ///
  /// The returned [Listing]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Listing>> insert(
    _i1.DatabaseSession session,
    List<Listing> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Listing>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Listing] and returns the inserted row.
  ///
  /// The returned [Listing] will have its `id` field set.
  Future<Listing> insertRow(
    _i1.DatabaseSession session,
    Listing row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Listing>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Listing]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Listing>> update(
    _i1.DatabaseSession session,
    List<Listing> rows, {
    _i1.ColumnSelections<ListingTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Listing>(
      rows,
      columns: columns?.call(Listing.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Listing]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Listing> updateRow(
    _i1.DatabaseSession session,
    Listing row, {
    _i1.ColumnSelections<ListingTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Listing>(
      row,
      columns: columns?.call(Listing.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Listing] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Listing?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<ListingUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Listing>(
      id,
      columnValues: columnValues(Listing.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Listing]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Listing>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ListingUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ListingTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ListingTable>? orderBy,
    _i1.OrderByListBuilder<ListingTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Listing>(
      columnValues: columnValues(Listing.t.updateTable),
      where: where(Listing.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Listing.t),
      orderByList: orderByList?.call(Listing.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Listing]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Listing>> delete(
    _i1.DatabaseSession session,
    List<Listing> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Listing>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Listing].
  Future<Listing> deleteRow(
    _i1.DatabaseSession session,
    Listing row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Listing>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Listing>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ListingTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Listing>(
      where: where(Listing.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ListingTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Listing>(
      where: where?.call(Listing.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Listing] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ListingTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Listing>(
      where: where(Listing.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
