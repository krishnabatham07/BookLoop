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

abstract class College
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  College._({
    this.id,
    required this.name,
    required this.city,
    this.emailDomain,
    bool? isActive,
    DateTime? createdAt,
  }) : isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory College({
    int? id,
    required String name,
    required String city,
    String? emailDomain,
    bool? isActive,
    DateTime? createdAt,
  }) = _CollegeImpl;

  factory College.fromJson(Map<String, dynamic> jsonSerialization) {
    return College(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      city: jsonSerialization['city'] as String,
      emailDomain: jsonSerialization['emailDomain'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CollegeTable();

  static const db = CollegeRepository._();

  @override
  int? id;

  String name;

  String city;

  String? emailDomain;

  bool isActive;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [College]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  College copyWith({
    int? id,
    String? name,
    String? city,
    String? emailDomain,
    bool? isActive,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'College',
      if (id != null) 'id': id,
      'name': name,
      'city': city,
      if (emailDomain != null) 'emailDomain': emailDomain,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'College',
      if (id != null) 'id': id,
      'name': name,
      'city': city,
      if (emailDomain != null) 'emailDomain': emailDomain,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
    };
  }

  static CollegeInclude include() {
    return CollegeInclude._();
  }

  static CollegeIncludeList includeList({
    _i1.WhereExpressionBuilder<CollegeTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CollegeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CollegeTable>? orderByList,
    CollegeInclude? include,
  }) {
    return CollegeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(College.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(College.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CollegeImpl extends College {
  _CollegeImpl({
    int? id,
    required String name,
    required String city,
    String? emailDomain,
    bool? isActive,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         city: city,
         emailDomain: emailDomain,
         isActive: isActive,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [College]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  College copyWith({
    Object? id = _Undefined,
    String? name,
    String? city,
    Object? emailDomain = _Undefined,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return College(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      city: city ?? this.city,
      emailDomain: emailDomain is String? ? emailDomain : this.emailDomain,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CollegeUpdateTable extends _i1.UpdateTable<CollegeTable> {
  CollegeUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> city(String value) => _i1.ColumnValue(
    table.city,
    value,
  );

  _i1.ColumnValue<String, String> emailDomain(String? value) => _i1.ColumnValue(
    table.emailDomain,
    value,
  );

  _i1.ColumnValue<bool, bool> isActive(bool value) => _i1.ColumnValue(
    table.isActive,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class CollegeTable extends _i1.Table<int?> {
  CollegeTable({super.tableRelation}) : super(tableName: 'college') {
    updateTable = CollegeUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    city = _i1.ColumnString(
      'city',
      this,
    );
    emailDomain = _i1.ColumnString(
      'emailDomain',
      this,
    );
    isActive = _i1.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CollegeUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnString city;

  late final _i1.ColumnString emailDomain;

  late final _i1.ColumnBool isActive;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    city,
    emailDomain,
    isActive,
    createdAt,
  ];
}

class CollegeInclude extends _i1.IncludeObject {
  CollegeInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => College.t;
}

class CollegeIncludeList extends _i1.IncludeList {
  CollegeIncludeList._({
    _i1.WhereExpressionBuilder<CollegeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(College.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => College.t;
}

class CollegeRepository {
  const CollegeRepository._();

  /// Returns a list of [College]s matching the given query parameters.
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
  Future<List<College>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CollegeTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CollegeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CollegeTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<College>(
      where: where?.call(College.t),
      orderBy: orderBy?.call(College.t),
      orderByList: orderByList?.call(College.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [College] matching the given query parameters.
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
  Future<College?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CollegeTable>? where,
    int? offset,
    _i1.OrderByBuilder<CollegeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CollegeTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<College>(
      where: where?.call(College.t),
      orderBy: orderBy?.call(College.t),
      orderByList: orderByList?.call(College.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [College] by its [id] or null if no such row exists.
  Future<College?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<College>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [College]s in the list and returns the inserted rows.
  ///
  /// The returned [College]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<College>> insert(
    _i1.DatabaseSession session,
    List<College> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<College>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [College] and returns the inserted row.
  ///
  /// The returned [College] will have its `id` field set.
  Future<College> insertRow(
    _i1.DatabaseSession session,
    College row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<College>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [College]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<College>> update(
    _i1.DatabaseSession session,
    List<College> rows, {
    _i1.ColumnSelections<CollegeTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<College>(
      rows,
      columns: columns?.call(College.t),
      transaction: transaction,
    );
  }

  /// Updates a single [College]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<College> updateRow(
    _i1.DatabaseSession session,
    College row, {
    _i1.ColumnSelections<CollegeTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<College>(
      row,
      columns: columns?.call(College.t),
      transaction: transaction,
    );
  }

  /// Updates a single [College] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<College?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<CollegeUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<College>(
      id,
      columnValues: columnValues(College.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [College]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<College>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<CollegeUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<CollegeTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CollegeTable>? orderBy,
    _i1.OrderByListBuilder<CollegeTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<College>(
      columnValues: columnValues(College.t.updateTable),
      where: where(College.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(College.t),
      orderByList: orderByList?.call(College.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [College]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<College>> delete(
    _i1.DatabaseSession session,
    List<College> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<College>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [College].
  Future<College> deleteRow(
    _i1.DatabaseSession session,
    College row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<College>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<College>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CollegeTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<College>(
      where: where(College.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CollegeTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<College>(
      where: where?.call(College.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [College] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CollegeTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<College>(
      where: where(College.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
