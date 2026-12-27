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

abstract class Favourite
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Favourite._({
    this.id,
    required this.userId,
    required this.listingId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Favourite({
    int? id,
    required int userId,
    required int listingId,
    DateTime? createdAt,
  }) = _FavouriteImpl;

  factory Favourite.fromJson(Map<String, dynamic> jsonSerialization) {
    return Favourite(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      listingId: jsonSerialization['listingId'] as int,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = FavouriteTable();

  static const db = FavouriteRepository._();

  @override
  int? id;

  int userId;

  int listingId;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Favourite]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Favourite copyWith({
    int? id,
    int? userId,
    int? listingId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Favourite',
      if (id != null) 'id': id,
      'userId': userId,
      'listingId': listingId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Favourite',
      if (id != null) 'id': id,
      'userId': userId,
      'listingId': listingId,
      'createdAt': createdAt.toJson(),
    };
  }

  static FavouriteInclude include() {
    return FavouriteInclude._();
  }

  static FavouriteIncludeList includeList({
    _i1.WhereExpressionBuilder<FavouriteTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<FavouriteTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<FavouriteTable>? orderByList,
    FavouriteInclude? include,
  }) {
    return FavouriteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Favourite.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Favourite.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FavouriteImpl extends Favourite {
  _FavouriteImpl({
    int? id,
    required int userId,
    required int listingId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         listingId: listingId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Favourite]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Favourite copyWith({
    Object? id = _Undefined,
    int? userId,
    int? listingId,
    DateTime? createdAt,
  }) {
    return Favourite(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      listingId: listingId ?? this.listingId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class FavouriteUpdateTable extends _i1.UpdateTable<FavouriteTable> {
  FavouriteUpdateTable(super.table);

  _i1.ColumnValue<int, int> userId(int value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<int, int> listingId(int value) => _i1.ColumnValue(
    table.listingId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class FavouriteTable extends _i1.Table<int?> {
  FavouriteTable({super.tableRelation}) : super(tableName: 'favourite') {
    updateTable = FavouriteUpdateTable(this);
    userId = _i1.ColumnInt(
      'userId',
      this,
    );
    listingId = _i1.ColumnInt(
      'listingId',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final FavouriteUpdateTable updateTable;

  late final _i1.ColumnInt userId;

  late final _i1.ColumnInt listingId;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    userId,
    listingId,
    createdAt,
  ];
}

class FavouriteInclude extends _i1.IncludeObject {
  FavouriteInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Favourite.t;
}

class FavouriteIncludeList extends _i1.IncludeList {
  FavouriteIncludeList._({
    _i1.WhereExpressionBuilder<FavouriteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Favourite.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Favourite.t;
}

class FavouriteRepository {
  const FavouriteRepository._();

  /// Returns a list of [Favourite]s matching the given query parameters.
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
  Future<List<Favourite>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<FavouriteTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<FavouriteTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<FavouriteTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Favourite>(
      where: where?.call(Favourite.t),
      orderBy: orderBy?.call(Favourite.t),
      orderByList: orderByList?.call(Favourite.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Favourite] matching the given query parameters.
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
  Future<Favourite?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<FavouriteTable>? where,
    int? offset,
    _i1.OrderByBuilder<FavouriteTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<FavouriteTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Favourite>(
      where: where?.call(Favourite.t),
      orderBy: orderBy?.call(Favourite.t),
      orderByList: orderByList?.call(Favourite.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Favourite] by its [id] or null if no such row exists.
  Future<Favourite?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Favourite>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Favourite]s in the list and returns the inserted rows.
  ///
  /// The returned [Favourite]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Favourite>> insert(
    _i1.DatabaseSession session,
    List<Favourite> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Favourite>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Favourite] and returns the inserted row.
  ///
  /// The returned [Favourite] will have its `id` field set.
  Future<Favourite> insertRow(
    _i1.DatabaseSession session,
    Favourite row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Favourite>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Favourite]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Favourite>> update(
    _i1.DatabaseSession session,
    List<Favourite> rows, {
    _i1.ColumnSelections<FavouriteTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Favourite>(
      rows,
      columns: columns?.call(Favourite.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Favourite]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Favourite> updateRow(
    _i1.DatabaseSession session,
    Favourite row, {
    _i1.ColumnSelections<FavouriteTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Favourite>(
      row,
      columns: columns?.call(Favourite.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Favourite] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Favourite?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<FavouriteUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Favourite>(
      id,
      columnValues: columnValues(Favourite.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Favourite]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Favourite>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<FavouriteUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<FavouriteTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<FavouriteTable>? orderBy,
    _i1.OrderByListBuilder<FavouriteTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Favourite>(
      columnValues: columnValues(Favourite.t.updateTable),
      where: where(Favourite.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Favourite.t),
      orderByList: orderByList?.call(Favourite.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Favourite]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Favourite>> delete(
    _i1.DatabaseSession session,
    List<Favourite> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Favourite>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Favourite].
  Future<Favourite> deleteRow(
    _i1.DatabaseSession session,
    Favourite row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Favourite>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Favourite>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<FavouriteTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Favourite>(
      where: where(Favourite.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<FavouriteTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Favourite>(
      where: where?.call(Favourite.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Favourite] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<FavouriteTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Favourite>(
      where: where(Favourite.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
