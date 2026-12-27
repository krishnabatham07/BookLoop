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

abstract class RentalRecord
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  RentalRecord._({
    this.id,
    required this.transactionId,
    required this.startDate,
    required this.expectedReturnDate,
    this.actualReturnDate,
    required this.depositAmount,
    required this.rentalRate,
    bool? buyerConfirmedReturn,
    bool? sellerConfirmedReturn,
    String? status,
  }) : buyerConfirmedReturn = buyerConfirmedReturn ?? false,
       sellerConfirmedReturn = sellerConfirmedReturn ?? false,
       status = status ?? 'reserved';

  factory RentalRecord({
    int? id,
    required int transactionId,
    required DateTime startDate,
    required DateTime expectedReturnDate,
    DateTime? actualReturnDate,
    required double depositAmount,
    required double rentalRate,
    bool? buyerConfirmedReturn,
    bool? sellerConfirmedReturn,
    String? status,
  }) = _RentalRecordImpl;

  factory RentalRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return RentalRecord(
      id: jsonSerialization['id'] as int?,
      transactionId: jsonSerialization['transactionId'] as int,
      startDate: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      expectedReturnDate: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['expectedReturnDate'],
      ),
      actualReturnDate: jsonSerialization['actualReturnDate'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['actualReturnDate'],
            ),
      depositAmount: (jsonSerialization['depositAmount'] as num).toDouble(),
      rentalRate: (jsonSerialization['rentalRate'] as num).toDouble(),
      buyerConfirmedReturn: jsonSerialization['buyerConfirmedReturn'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['buyerConfirmedReturn'],
            ),
      sellerConfirmedReturn: jsonSerialization['sellerConfirmedReturn'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(
              jsonSerialization['sellerConfirmedReturn'],
            ),
      status: jsonSerialization['status'] as String?,
    );
  }

  static final t = RentalRecordTable();

  static const db = RentalRecordRepository._();

  @override
  int? id;

  int transactionId;

  DateTime startDate;

  DateTime expectedReturnDate;

  DateTime? actualReturnDate;

  double depositAmount;

  double rentalRate;

  bool buyerConfirmedReturn;

  bool sellerConfirmedReturn;

  String status;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [RentalRecord]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RentalRecord copyWith({
    int? id,
    int? transactionId,
    DateTime? startDate,
    DateTime? expectedReturnDate,
    DateTime? actualReturnDate,
    double? depositAmount,
    double? rentalRate,
    bool? buyerConfirmedReturn,
    bool? sellerConfirmedReturn,
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RentalRecord',
      if (id != null) 'id': id,
      'transactionId': transactionId,
      'startDate': startDate.toJson(),
      'expectedReturnDate': expectedReturnDate.toJson(),
      if (actualReturnDate != null)
        'actualReturnDate': actualReturnDate?.toJson(),
      'depositAmount': depositAmount,
      'rentalRate': rentalRate,
      'buyerConfirmedReturn': buyerConfirmedReturn,
      'sellerConfirmedReturn': sellerConfirmedReturn,
      'status': status,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RentalRecord',
      if (id != null) 'id': id,
      'transactionId': transactionId,
      'startDate': startDate.toJson(),
      'expectedReturnDate': expectedReturnDate.toJson(),
      if (actualReturnDate != null)
        'actualReturnDate': actualReturnDate?.toJson(),
      'depositAmount': depositAmount,
      'rentalRate': rentalRate,
      'buyerConfirmedReturn': buyerConfirmedReturn,
      'sellerConfirmedReturn': sellerConfirmedReturn,
      'status': status,
    };
  }

  static RentalRecordInclude include() {
    return RentalRecordInclude._();
  }

  static RentalRecordIncludeList includeList({
    _i1.WhereExpressionBuilder<RentalRecordTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RentalRecordTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RentalRecordTable>? orderByList,
    RentalRecordInclude? include,
  }) {
    return RentalRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RentalRecord.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RentalRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RentalRecordImpl extends RentalRecord {
  _RentalRecordImpl({
    int? id,
    required int transactionId,
    required DateTime startDate,
    required DateTime expectedReturnDate,
    DateTime? actualReturnDate,
    required double depositAmount,
    required double rentalRate,
    bool? buyerConfirmedReturn,
    bool? sellerConfirmedReturn,
    String? status,
  }) : super._(
         id: id,
         transactionId: transactionId,
         startDate: startDate,
         expectedReturnDate: expectedReturnDate,
         actualReturnDate: actualReturnDate,
         depositAmount: depositAmount,
         rentalRate: rentalRate,
         buyerConfirmedReturn: buyerConfirmedReturn,
         sellerConfirmedReturn: sellerConfirmedReturn,
         status: status,
       );

  /// Returns a shallow copy of this [RentalRecord]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RentalRecord copyWith({
    Object? id = _Undefined,
    int? transactionId,
    DateTime? startDate,
    DateTime? expectedReturnDate,
    Object? actualReturnDate = _Undefined,
    double? depositAmount,
    double? rentalRate,
    bool? buyerConfirmedReturn,
    bool? sellerConfirmedReturn,
    String? status,
  }) {
    return RentalRecord(
      id: id is int? ? id : this.id,
      transactionId: transactionId ?? this.transactionId,
      startDate: startDate ?? this.startDate,
      expectedReturnDate: expectedReturnDate ?? this.expectedReturnDate,
      actualReturnDate: actualReturnDate is DateTime?
          ? actualReturnDate
          : this.actualReturnDate,
      depositAmount: depositAmount ?? this.depositAmount,
      rentalRate: rentalRate ?? this.rentalRate,
      buyerConfirmedReturn: buyerConfirmedReturn ?? this.buyerConfirmedReturn,
      sellerConfirmedReturn:
          sellerConfirmedReturn ?? this.sellerConfirmedReturn,
      status: status ?? this.status,
    );
  }
}

class RentalRecordUpdateTable extends _i1.UpdateTable<RentalRecordTable> {
  RentalRecordUpdateTable(super.table);

  _i1.ColumnValue<int, int> transactionId(int value) => _i1.ColumnValue(
    table.transactionId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> startDate(DateTime value) =>
      _i1.ColumnValue(
        table.startDate,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> expectedReturnDate(DateTime value) =>
      _i1.ColumnValue(
        table.expectedReturnDate,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> actualReturnDate(DateTime? value) =>
      _i1.ColumnValue(
        table.actualReturnDate,
        value,
      );

  _i1.ColumnValue<double, double> depositAmount(double value) =>
      _i1.ColumnValue(
        table.depositAmount,
        value,
      );

  _i1.ColumnValue<double, double> rentalRate(double value) => _i1.ColumnValue(
    table.rentalRate,
    value,
  );

  _i1.ColumnValue<bool, bool> buyerConfirmedReturn(bool value) =>
      _i1.ColumnValue(
        table.buyerConfirmedReturn,
        value,
      );

  _i1.ColumnValue<bool, bool> sellerConfirmedReturn(bool value) =>
      _i1.ColumnValue(
        table.sellerConfirmedReturn,
        value,
      );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
    value,
  );
}

class RentalRecordTable extends _i1.Table<int?> {
  RentalRecordTable({super.tableRelation}) : super(tableName: 'rental_record') {
    updateTable = RentalRecordUpdateTable(this);
    transactionId = _i1.ColumnInt(
      'transactionId',
      this,
    );
    startDate = _i1.ColumnDateTime(
      'startDate',
      this,
    );
    expectedReturnDate = _i1.ColumnDateTime(
      'expectedReturnDate',
      this,
    );
    actualReturnDate = _i1.ColumnDateTime(
      'actualReturnDate',
      this,
    );
    depositAmount = _i1.ColumnDouble(
      'depositAmount',
      this,
    );
    rentalRate = _i1.ColumnDouble(
      'rentalRate',
      this,
    );
    buyerConfirmedReturn = _i1.ColumnBool(
      'buyerConfirmedReturn',
      this,
      hasDefault: true,
    );
    sellerConfirmedReturn = _i1.ColumnBool(
      'sellerConfirmedReturn',
      this,
      hasDefault: true,
    );
    status = _i1.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
  }

  late final RentalRecordUpdateTable updateTable;

  late final _i1.ColumnInt transactionId;

  late final _i1.ColumnDateTime startDate;

  late final _i1.ColumnDateTime expectedReturnDate;

  late final _i1.ColumnDateTime actualReturnDate;

  late final _i1.ColumnDouble depositAmount;

  late final _i1.ColumnDouble rentalRate;

  late final _i1.ColumnBool buyerConfirmedReturn;

  late final _i1.ColumnBool sellerConfirmedReturn;

  late final _i1.ColumnString status;

  @override
  List<_i1.Column> get columns => [
    id,
    transactionId,
    startDate,
    expectedReturnDate,
    actualReturnDate,
    depositAmount,
    rentalRate,
    buyerConfirmedReturn,
    sellerConfirmedReturn,
    status,
  ];
}

class RentalRecordInclude extends _i1.IncludeObject {
  RentalRecordInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => RentalRecord.t;
}

class RentalRecordIncludeList extends _i1.IncludeList {
  RentalRecordIncludeList._({
    _i1.WhereExpressionBuilder<RentalRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RentalRecord.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => RentalRecord.t;
}

class RentalRecordRepository {
  const RentalRecordRepository._();

  /// Returns a list of [RentalRecord]s matching the given query parameters.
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
  Future<List<RentalRecord>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RentalRecordTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RentalRecordTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RentalRecordTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RentalRecord>(
      where: where?.call(RentalRecord.t),
      orderBy: orderBy?.call(RentalRecord.t),
      orderByList: orderByList?.call(RentalRecord.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [RentalRecord] matching the given query parameters.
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
  Future<RentalRecord?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RentalRecordTable>? where,
    int? offset,
    _i1.OrderByBuilder<RentalRecordTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RentalRecordTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RentalRecord>(
      where: where?.call(RentalRecord.t),
      orderBy: orderBy?.call(RentalRecord.t),
      orderByList: orderByList?.call(RentalRecord.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RentalRecord] by its [id] or null if no such row exists.
  Future<RentalRecord?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RentalRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RentalRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [RentalRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<RentalRecord>> insert(
    _i1.DatabaseSession session,
    List<RentalRecord> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<RentalRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [RentalRecord] and returns the inserted row.
  ///
  /// The returned [RentalRecord] will have its `id` field set.
  Future<RentalRecord> insertRow(
    _i1.DatabaseSession session,
    RentalRecord row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RentalRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RentalRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RentalRecord>> update(
    _i1.DatabaseSession session,
    List<RentalRecord> rows, {
    _i1.ColumnSelections<RentalRecordTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RentalRecord>(
      rows,
      columns: columns?.call(RentalRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RentalRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RentalRecord> updateRow(
    _i1.DatabaseSession session,
    RentalRecord row, {
    _i1.ColumnSelections<RentalRecordTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RentalRecord>(
      row,
      columns: columns?.call(RentalRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RentalRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RentalRecord?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<RentalRecordUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<RentalRecord>(
      id,
      columnValues: columnValues(RentalRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RentalRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RentalRecord>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<RentalRecordUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<RentalRecordTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RentalRecordTable>? orderBy,
    _i1.OrderByListBuilder<RentalRecordTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RentalRecord>(
      columnValues: columnValues(RentalRecord.t.updateTable),
      where: where(RentalRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RentalRecord.t),
      orderByList: orderByList?.call(RentalRecord.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RentalRecord]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RentalRecord>> delete(
    _i1.DatabaseSession session,
    List<RentalRecord> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RentalRecord>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RentalRecord].
  Future<RentalRecord> deleteRow(
    _i1.DatabaseSession session,
    RentalRecord row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RentalRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RentalRecord>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RentalRecordTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RentalRecord>(
      where: where(RentalRecord.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RentalRecordTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RentalRecord>(
      where: where?.call(RentalRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RentalRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RentalRecordTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RentalRecord>(
      where: where(RentalRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
