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

abstract class BookTransaction
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = BookTransactionTable();

  static const db = BookTransactionRepository._();

  @override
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

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static BookTransactionInclude include() {
    return BookTransactionInclude._();
  }

  static BookTransactionIncludeList includeList({
    _i1.WhereExpressionBuilder<BookTransactionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<BookTransactionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<BookTransactionTable>? orderByList,
    BookTransactionInclude? include,
  }) {
    return BookTransactionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BookTransaction.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(BookTransaction.t),
      include: include,
    );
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

class BookTransactionUpdateTable extends _i1.UpdateTable<BookTransactionTable> {
  BookTransactionUpdateTable(super.table);

  _i1.ColumnValue<int, int> listingId(int value) => _i1.ColumnValue(
    table.listingId,
    value,
  );

  _i1.ColumnValue<int, int> buyerId(int value) => _i1.ColumnValue(
    table.buyerId,
    value,
  );

  _i1.ColumnValue<int, int> sellerId(int value) => _i1.ColumnValue(
    table.sellerId,
    value,
  );

  _i1.ColumnValue<int, int> offerId(int? value) => _i1.ColumnValue(
    table.offerId,
    value,
  );

  _i1.ColumnValue<String, String> transactionType(String value) =>
      _i1.ColumnValue(
        table.transactionType,
        value,
      );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<double, double> agreedPrice(double? value) => _i1.ColumnValue(
    table.agreedPrice,
    value,
  );

  _i1.ColumnValue<String, String> exchangeNotes(String? value) =>
      _i1.ColumnValue(
        table.exchangeNotes,
        value,
      );

  _i1.ColumnValue<String, String> meetupLocation(String? value) =>
      _i1.ColumnValue(
        table.meetupLocation,
        value,
      );

  _i1.ColumnValue<bool, bool> buyerConfirmedHandover(bool value) =>
      _i1.ColumnValue(
        table.buyerConfirmedHandover,
        value,
      );

  _i1.ColumnValue<bool, bool> sellerConfirmedHandover(bool value) =>
      _i1.ColumnValue(
        table.sellerConfirmedHandover,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.completedAt,
        value,
      );
}

class BookTransactionTable extends _i1.Table<int?> {
  BookTransactionTable({super.tableRelation})
    : super(tableName: 'book_transaction') {
    updateTable = BookTransactionUpdateTable(this);
    listingId = _i1.ColumnInt(
      'listingId',
      this,
    );
    buyerId = _i1.ColumnInt(
      'buyerId',
      this,
    );
    sellerId = _i1.ColumnInt(
      'sellerId',
      this,
    );
    offerId = _i1.ColumnInt(
      'offerId',
      this,
    );
    transactionType = _i1.ColumnString(
      'transactionType',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
    );
    agreedPrice = _i1.ColumnDouble(
      'agreedPrice',
      this,
    );
    exchangeNotes = _i1.ColumnString(
      'exchangeNotes',
      this,
    );
    meetupLocation = _i1.ColumnString(
      'meetupLocation',
      this,
    );
    buyerConfirmedHandover = _i1.ColumnBool(
      'buyerConfirmedHandover',
      this,
      hasDefault: true,
    );
    sellerConfirmedHandover = _i1.ColumnBool(
      'sellerConfirmedHandover',
      this,
      hasDefault: true,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    completedAt = _i1.ColumnDateTime(
      'completedAt',
      this,
    );
  }

  late final BookTransactionUpdateTable updateTable;

  late final _i1.ColumnInt listingId;

  late final _i1.ColumnInt buyerId;

  late final _i1.ColumnInt sellerId;

  late final _i1.ColumnInt offerId;

  late final _i1.ColumnString transactionType;

  late final _i1.ColumnString status;

  late final _i1.ColumnDouble agreedPrice;

  late final _i1.ColumnString exchangeNotes;

  late final _i1.ColumnString meetupLocation;

  late final _i1.ColumnBool buyerConfirmedHandover;

  late final _i1.ColumnBool sellerConfirmedHandover;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime completedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    listingId,
    buyerId,
    sellerId,
    offerId,
    transactionType,
    status,
    agreedPrice,
    exchangeNotes,
    meetupLocation,
    buyerConfirmedHandover,
    sellerConfirmedHandover,
    createdAt,
    completedAt,
  ];
}

class BookTransactionInclude extends _i1.IncludeObject {
  BookTransactionInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => BookTransaction.t;
}

class BookTransactionIncludeList extends _i1.IncludeList {
  BookTransactionIncludeList._({
    _i1.WhereExpressionBuilder<BookTransactionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BookTransaction.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => BookTransaction.t;
}

class BookTransactionRepository {
  const BookTransactionRepository._();

  /// Returns a list of [BookTransaction]s matching the given query parameters.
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
  Future<List<BookTransaction>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<BookTransactionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<BookTransactionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<BookTransactionTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BookTransaction>(
      where: where?.call(BookTransaction.t),
      orderBy: orderBy?.call(BookTransaction.t),
      orderByList: orderByList?.call(BookTransaction.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [BookTransaction] matching the given query parameters.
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
  Future<BookTransaction?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<BookTransactionTable>? where,
    int? offset,
    _i1.OrderByBuilder<BookTransactionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<BookTransactionTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BookTransaction>(
      where: where?.call(BookTransaction.t),
      orderBy: orderBy?.call(BookTransaction.t),
      orderByList: orderByList?.call(BookTransaction.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BookTransaction] by its [id] or null if no such row exists.
  Future<BookTransaction?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BookTransaction>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BookTransaction]s in the list and returns the inserted rows.
  ///
  /// The returned [BookTransaction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<BookTransaction>> insert(
    _i1.DatabaseSession session,
    List<BookTransaction> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<BookTransaction>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [BookTransaction] and returns the inserted row.
  ///
  /// The returned [BookTransaction] will have its `id` field set.
  Future<BookTransaction> insertRow(
    _i1.DatabaseSession session,
    BookTransaction row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<BookTransaction>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [BookTransaction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<BookTransaction>> update(
    _i1.DatabaseSession session,
    List<BookTransaction> rows, {
    _i1.ColumnSelections<BookTransactionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<BookTransaction>(
      rows,
      columns: columns?.call(BookTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BookTransaction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BookTransaction> updateRow(
    _i1.DatabaseSession session,
    BookTransaction row, {
    _i1.ColumnSelections<BookTransactionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<BookTransaction>(
      row,
      columns: columns?.call(BookTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BookTransaction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BookTransaction?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<BookTransactionUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<BookTransaction>(
      id,
      columnValues: columnValues(BookTransaction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BookTransaction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<BookTransaction>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<BookTransactionUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<BookTransactionTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<BookTransactionTable>? orderBy,
    _i1.OrderByListBuilder<BookTransactionTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<BookTransaction>(
      columnValues: columnValues(BookTransaction.t.updateTable),
      where: where(BookTransaction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BookTransaction.t),
      orderByList: orderByList?.call(BookTransaction.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [BookTransaction]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<BookTransaction>> delete(
    _i1.DatabaseSession session,
    List<BookTransaction> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<BookTransaction>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [BookTransaction].
  Future<BookTransaction> deleteRow(
    _i1.DatabaseSession session,
    BookTransaction row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BookTransaction>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<BookTransaction>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<BookTransactionTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<BookTransaction>(
      where: where(BookTransaction.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<BookTransactionTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<BookTransaction>(
      where: where?.call(BookTransaction.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BookTransaction] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<BookTransactionTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BookTransaction>(
      where: where(BookTransaction.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
