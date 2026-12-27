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

abstract class Conversation implements _i1.SerializableModel {
  Conversation._({
    this.id,
    required this.listingId,
    required this.buyerId,
    required this.sellerId,
    this.lastMessageText,
    DateTime? lastMessageAt,
    DateTime? createdAt,
  }) : lastMessageAt = lastMessageAt ?? DateTime.now(),
       createdAt = createdAt ?? DateTime.now();

  factory Conversation({
    int? id,
    required int listingId,
    required int buyerId,
    required int sellerId,
    String? lastMessageText,
    DateTime? lastMessageAt,
    DateTime? createdAt,
  }) = _ConversationImpl;

  factory Conversation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Conversation(
      id: jsonSerialization['id'] as int?,
      listingId: jsonSerialization['listingId'] as int,
      buyerId: jsonSerialization['buyerId'] as int,
      sellerId: jsonSerialization['sellerId'] as int,
      lastMessageText: jsonSerialization['lastMessageText'] as String?,
      lastMessageAt: jsonSerialization['lastMessageAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastMessageAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int listingId;

  int buyerId;

  int sellerId;

  String? lastMessageText;

  DateTime lastMessageAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [Conversation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Conversation copyWith({
    int? id,
    int? listingId,
    int? buyerId,
    int? sellerId,
    String? lastMessageText,
    DateTime? lastMessageAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Conversation',
      if (id != null) 'id': id,
      'listingId': listingId,
      'buyerId': buyerId,
      'sellerId': sellerId,
      if (lastMessageText != null) 'lastMessageText': lastMessageText,
      'lastMessageAt': lastMessageAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConversationImpl extends Conversation {
  _ConversationImpl({
    int? id,
    required int listingId,
    required int buyerId,
    required int sellerId,
    String? lastMessageText,
    DateTime? lastMessageAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         listingId: listingId,
         buyerId: buyerId,
         sellerId: sellerId,
         lastMessageText: lastMessageText,
         lastMessageAt: lastMessageAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Conversation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Conversation copyWith({
    Object? id = _Undefined,
    int? listingId,
    int? buyerId,
    int? sellerId,
    Object? lastMessageText = _Undefined,
    DateTime? lastMessageAt,
    DateTime? createdAt,
  }) {
    return Conversation(
      id: id is int? ? id : this.id,
      listingId: listingId ?? this.listingId,
      buyerId: buyerId ?? this.buyerId,
      sellerId: sellerId ?? this.sellerId,
      lastMessageText: lastMessageText is String?
          ? lastMessageText
          : this.lastMessageText,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
