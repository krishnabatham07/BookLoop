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

abstract class RentalRecord implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
