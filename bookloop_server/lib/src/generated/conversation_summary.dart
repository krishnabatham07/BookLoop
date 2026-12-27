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
import 'conversation.dart' as _i2;
import 'listing.dart' as _i3;
import 'user_profile.dart' as _i4;
import 'package:bookloop_server/src/generated/protocol.dart' as _i5;

abstract class ConversationSummary
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ConversationSummary._({
    required this.conversation,
    required this.listing,
    this.listingImageUrl,
    required this.otherUser,
    required this.unreadCount,
  });

  factory ConversationSummary({
    required _i2.Conversation conversation,
    required _i3.Listing listing,
    String? listingImageUrl,
    required _i4.UserProfile otherUser,
    required int unreadCount,
  }) = _ConversationSummaryImpl;

  factory ConversationSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConversationSummary(
      conversation: _i5.Protocol().deserialize<_i2.Conversation>(
        jsonSerialization['conversation'],
      ),
      listing: _i5.Protocol().deserialize<_i3.Listing>(
        jsonSerialization['listing'],
      ),
      listingImageUrl: jsonSerialization['listingImageUrl'] as String?,
      otherUser: _i5.Protocol().deserialize<_i4.UserProfile>(
        jsonSerialization['otherUser'],
      ),
      unreadCount: jsonSerialization['unreadCount'] as int,
    );
  }

  _i2.Conversation conversation;

  _i3.Listing listing;

  String? listingImageUrl;

  _i4.UserProfile otherUser;

  int unreadCount;

  /// Returns a shallow copy of this [ConversationSummary]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ConversationSummary copyWith({
    _i2.Conversation? conversation,
    _i3.Listing? listing,
    String? listingImageUrl,
    _i4.UserProfile? otherUser,
    int? unreadCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConversationSummary',
      'conversation': conversation.toJson(),
      'listing': listing.toJson(),
      if (listingImageUrl != null) 'listingImageUrl': listingImageUrl,
      'otherUser': otherUser.toJson(),
      'unreadCount': unreadCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConversationSummary',
      'conversation': conversation.toJsonForProtocol(),
      'listing': listing.toJsonForProtocol(),
      if (listingImageUrl != null) 'listingImageUrl': listingImageUrl,
      'otherUser': otherUser.toJsonForProtocol(),
      'unreadCount': unreadCount,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConversationSummaryImpl extends ConversationSummary {
  _ConversationSummaryImpl({
    required _i2.Conversation conversation,
    required _i3.Listing listing,
    String? listingImageUrl,
    required _i4.UserProfile otherUser,
    required int unreadCount,
  }) : super._(
         conversation: conversation,
         listing: listing,
         listingImageUrl: listingImageUrl,
         otherUser: otherUser,
         unreadCount: unreadCount,
       );

  /// Returns a shallow copy of this [ConversationSummary]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ConversationSummary copyWith({
    _i2.Conversation? conversation,
    _i3.Listing? listing,
    Object? listingImageUrl = _Undefined,
    _i4.UserProfile? otherUser,
    int? unreadCount,
  }) {
    return ConversationSummary(
      conversation: conversation ?? this.conversation.copyWith(),
      listing: listing ?? this.listing.copyWith(),
      listingImageUrl: listingImageUrl is String?
          ? listingImageUrl
          : this.listingImageUrl,
      otherUser: otherUser ?? this.otherUser.copyWith(),
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }
}
