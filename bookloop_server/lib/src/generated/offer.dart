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

abstract class Offer implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Offer._({
    this.id,
    required this.listingId,
    required this.buyerId,
    required this.sellerId,
    this.proposedPrice,
    required this.offerType,
    this.proposedExchangeBook,
    this.rentalDays,
    this.message,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? 'pending',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Offer({
    int? id,
    required int listingId,
    required int buyerId,
    required int sellerId,
    double? proposedPrice,
    required String offerType,
    String? proposedExchangeBook,
    int? rentalDays,
    String? message,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _OfferImpl;

  factory Offer.fromJson(Map<String, dynamic> jsonSerialization) {
    return Offer(
      id: jsonSerialization['id'] as int?,
      listingId: jsonSerialization['listingId'] as int,
      buyerId: jsonSerialization['buyerId'] as int,
      sellerId: jsonSerialization['sellerId'] as int,
      proposedPrice: (jsonSerialization['proposedPrice'] as num?)?.toDouble(),
      offerType: jsonSerialization['offerType'] as String,
      proposedExchangeBook:
          jsonSerialization['proposedExchangeBook'] as String?,
      rentalDays: jsonSerialization['rentalDays'] as int?,
      message: jsonSerialization['message'] as String?,
      status: jsonSerialization['status'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = OfferTable();

  static const db = OfferRepository._();

  @override
  int? id;

  int listingId;

  int buyerId;

  int sellerId;

  double? proposedPrice;

  String offerType;

  String? proposedExchangeBook;

  int? rentalDays;

  String? message;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Offer]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Offer copyWith({
    int? id,
    int? listingId,
    int? buyerId,
    int? sellerId,
    double? proposedPrice,
    String? offerType,
    String? proposedExchangeBook,
    int? rentalDays,
    String? message,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Offer',
      if (id != null) 'id': id,
      'listingId': listingId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      if (proposedPrice != null) 'proposedPrice': proposedPrice,
      'offerType': offerType,
      if (proposedExchangeBook != null)
        'proposedExchangeBook': proposedExchangeBook,
      if (rentalDays != null) 'rentalDays': rentalDays,
      if (message != null) 'message': message,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Offer',
      if (id != null) 'id': id,
      'listingId': listingId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      if (proposedPrice != null) 'proposedPrice': proposedPrice,
      'offerType': offerType,
      if (proposedExchangeBook != null)
        'proposedExchangeBook': proposedExchangeBook,
      if (rentalDays != null) 'rentalDays': rentalDays,
      if (message != null) 'message': message,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static OfferInclude include() {
    return OfferInclude._();
  }

  static OfferIncludeList includeList({
    _i1.WhereExpressionBuilder<OfferTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<OfferTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<OfferTable>? orderByList,
    OfferInclude? include,
  }) {
    return OfferIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Offer.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Offer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OfferImpl extends Offer {
  _OfferImpl({
    int? id,
    required int listingId,
    required int buyerId,
    required int sellerId,
    double? proposedPrice,
    required String offerType,
    String? proposedExchangeBook,
    int? rentalDays,
    String? message,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         listingId: listingId,
         buyerId: buyerId,
         sellerId: sellerId,
         proposedPrice: proposedPrice,
         offerType: offerType,
         proposedExchangeBook: proposedExchangeBook,
         rentalDays: rentalDays,
         message: message,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Offer]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Offer copyWith({
    Object? id = _Undefined,
    int? listingId,
    int? buyerId,
    int? sellerId,
    Object? proposedPrice = _Undefined,
    String? offerType,
    Object? proposedExchangeBook = _Undefined,
    Object? rentalDays = _Undefined,
    Object? message = _Undefined,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Offer(
      id: id is int? ? id : this.id,
      listingId: listingId ?? this.listingId,
      buyerId: buyerId ?? this.buyerId,
      sellerId: sellerId ?? this.sellerId,
      proposedPrice: proposedPrice is double?
          ? proposedPrice
          : this.proposedPrice,
      offerType: offerType ?? this.offerType,
      proposedExchangeBook: proposedExchangeBook is String?
          ? proposedExchangeBook
          : this.proposedExchangeBook,
      rentalDays: rentalDays is int? ? rentalDays : this.rentalDays,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class OfferUpdateTable extends _i1.UpdateTable<OfferTable> {
  OfferUpdateTable(super.table);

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

  _i1.ColumnValue<double, double> proposedPrice(double? value) =>
      _i1.ColumnValue(
        table.proposedPrice,
        value,
      );

  _i1.ColumnValue<String, String> offerType(String value) => _i1.ColumnValue(
    table.offerType,
    value,
  );

  _i1.ColumnValue<String, String> proposedExchangeBook(String? value) =>
      _i1.ColumnValue(
        table.proposedExchangeBook,
        value,
      );

  _i1.ColumnValue<int, int> rentalDays(int? value) => _i1.ColumnValue(
    table.rentalDays,
    value,
  );

  _i1.ColumnValue<String, String> message(String? value) => _i1.ColumnValue(
    table.message,
    value,
  );

  _i1.ColumnValue<String, String> status(String value) => _i1.ColumnValue(
    table.status,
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

class OfferTable extends _i1.Table<int?> {
  OfferTable({super.tableRelation}) : super(tableName: 'offer') {
    updateTable = OfferUpdateTable(this);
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
    proposedPrice = _i1.ColumnDouble(
      'proposedPrice',
      this,
    );
    offerType = _i1.ColumnString(
      'offerType',
      this,
    );
    proposedExchangeBook = _i1.ColumnString(
      'proposedExchangeBook',
      this,
    );
    rentalDays = _i1.ColumnInt(
      'rentalDays',
      this,
    );
    message = _i1.ColumnString(
      'message',
      this,
    );
    status = _i1.ColumnString(
      'status',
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

  late final OfferUpdateTable updateTable;

  late final _i1.ColumnInt listingId;

  late final _i1.ColumnInt buyerId;

  late final _i1.ColumnInt sellerId;

  late final _i1.ColumnDouble proposedPrice;

  late final _i1.ColumnString offerType;

  late final _i1.ColumnString proposedExchangeBook;

  late final _i1.ColumnInt rentalDays;

  late final _i1.ColumnString message;

  late final _i1.ColumnString status;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    listingId,
    buyerId,
    sellerId,
    proposedPrice,
    offerType,
    proposedExchangeBook,
    rentalDays,
    message,
    status,
    createdAt,
    updatedAt,
  ];
}

class OfferInclude extends _i1.IncludeObject {
  OfferInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Offer.t;
}

class OfferIncludeList extends _i1.IncludeList {
  OfferIncludeList._({
    _i1.WhereExpressionBuilder<OfferTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Offer.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Offer.t;
}

class OfferRepository {
  const OfferRepository._();

  /// Returns a list of [Offer]s matching the given query parameters.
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
  Future<List<Offer>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<OfferTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<OfferTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<OfferTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Offer>(
      where: where?.call(Offer.t),
      orderBy: orderBy?.call(Offer.t),
      orderByList: orderByList?.call(Offer.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Offer] matching the given query parameters.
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
  Future<Offer?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<OfferTable>? where,
    int? offset,
    _i1.OrderByBuilder<OfferTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<OfferTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Offer>(
      where: where?.call(Offer.t),
      orderBy: orderBy?.call(Offer.t),
      orderByList: orderByList?.call(Offer.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Offer] by its [id] or null if no such row exists.
  Future<Offer?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Offer>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Offer]s in the list and returns the inserted rows.
  ///
  /// The returned [Offer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Offer>> insert(
    _i1.DatabaseSession session,
    List<Offer> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Offer>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Offer] and returns the inserted row.
  ///
  /// The returned [Offer] will have its `id` field set.
  Future<Offer> insertRow(
    _i1.DatabaseSession session,
    Offer row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Offer>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Offer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Offer>> update(
    _i1.DatabaseSession session,
    List<Offer> rows, {
    _i1.ColumnSelections<OfferTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Offer>(
      rows,
      columns: columns?.call(Offer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Offer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Offer> updateRow(
    _i1.DatabaseSession session,
    Offer row, {
    _i1.ColumnSelections<OfferTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Offer>(
      row,
      columns: columns?.call(Offer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Offer] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Offer?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<OfferUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Offer>(
      id,
      columnValues: columnValues(Offer.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Offer]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Offer>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<OfferUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<OfferTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<OfferTable>? orderBy,
    _i1.OrderByListBuilder<OfferTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Offer>(
      columnValues: columnValues(Offer.t.updateTable),
      where: where(Offer.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Offer.t),
      orderByList: orderByList?.call(Offer.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Offer]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Offer>> delete(
    _i1.DatabaseSession session,
    List<Offer> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Offer>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Offer].
  Future<Offer> deleteRow(
    _i1.DatabaseSession session,
    Offer row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Offer>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Offer>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<OfferTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Offer>(
      where: where(Offer.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<OfferTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Offer>(
      where: where?.call(Offer.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Offer] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<OfferTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Offer>(
      where: where(Offer.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
