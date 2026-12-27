import 'package:serverpod/serverpod.dart' hide Message;

import '../business/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/notification_service.dart';
import '../utils/validators.dart';

class ChatEndpoint extends Endpoint {
  static String _channelName(int conversationId) =>
      'bookloop-chat-$conversationId';

  /// Creates or retrieves an existing conversation between the authenticated buyer
  /// and the listing's seller.
  Future<Conversation> createConversation(
    Session session,
    int listingId,
  ) async {
    final buyer = await AuthGuard.requireProfile(session);
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null || listing.status == 'removed') {
      throw BookLoopException(message: 'Listing not found.', code: 'not_found');
    }
    if (listing.sellerId == buyer.id) {
      throw BookLoopException(
        message: 'You cannot start a chat on your own listing.',
        code: 'self_chat',
      );
    }

    final existing = await Conversation.db.findFirstRow(
      session,
      where: (t) =>
          t.listingId.equals(listingId) & t.buyerId.equals(buyer.id!),
    );
    if (existing != null) return existing;

    final now = DateTime.now().toUtc();
    return Conversation.db.insertRow(
      session,
      Conversation(
        listingId: listingId,
        buyerId: buyer.id!,
        sellerId: listing.sellerId,
        lastMessageText: null,
        lastMessageAt: now,
        createdAt: now,
      ),
    );
  }

  /// Returns all conversations for the authenticated user with listing info,
  /// counterparty profile, and unread counts.
  Future<List<ConversationSummary>> getConversations(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    final conversations = await Conversation.db.find(
      session,
      where: (t) => t.buyerId.equals(user.id!) | t.sellerId.equals(user.id!),
      orderBy: (t) => t.lastMessageAt,
      orderDescending: true,
      limit: 100,
    );
    if (conversations.isEmpty) return [];

    final listingIds = conversations.map((c) => c.listingId).toSet();
    final otherUserIds = conversations
        .map((c) => c.buyerId == user.id ? c.sellerId : c.buyerId)
        .toSet();
    final convIds = conversations.map((c) => c.id!).toSet();

    final results = await Future.wait([
      Listing.db.find(session, where: (t) => t.id.inSet(listingIds)),
      ListingImage.db.find(
        session,
        where: (t) => t.listingId.inSet(listingIds),
        orderBy: (t) => t.displayOrder,
      ),
      UserProfile.db.find(session, where: (t) => t.id.inSet(otherUserIds)),
      Message.db.find(
        session,
        where: (t) =>
            t.conversationId.inSet(convIds) &
            t.senderId.notEquals(user.id!) &
            t.readAt.equals(null),
      ),
    ]);

    final listings = {for (final l in results[0] as List<Listing>) l.id!: l};
    final firstImages = <int, String>{};
    for (final img in results[1] as List<ListingImage>) {
      firstImages.putIfAbsent(img.listingId, () => img.imageUrl);
    }
    final users = {for (final u in results[2] as List<UserProfile>) u.id!: u};
    final unreadCounts = <int, int>{};
    for (final msg in results[3] as List<Message>) {
      unreadCounts[msg.conversationId] =
          (unreadCounts[msg.conversationId] ?? 0) + 1;
    }

    final summaries = <ConversationSummary>[];
    for (final conv in conversations) {
      final listing = listings[conv.listingId];
      final otherId = conv.buyerId == user.id ? conv.sellerId : conv.buyerId;
      final otherUser = users[otherId];
      if (listing == null || otherUser == null) continue;

      summaries.add(
        ConversationSummary(
          conversation: conv,
          listing: listing,
          listingImageUrl: firstImages[conv.listingId],
          otherUser: otherUser.copyWith(fcmToken: null),
          unreadCount: unreadCounts[conv.id!] ?? 0,
        ),
      );
    }
    return summaries;
  }

  /// Paginated message history for a conversation the caller belongs to.
  Future<List<Message>> getMessages(
    Session session,
    int conversationId, {
    int? page,
    int? pageSize,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    final conv = await Conversation.db.findById(session, conversationId);
    if (conv == null) {
      throw BookLoopException(
        message: 'Conversation not found.',
        code: 'not_found',
      );
    }
    AuthGuard.requireParticipant(
      buyerId: conv.buyerId,
      sellerId: conv.sellerId,
      actor: user,
    );

    final safePage = Validators.clampPage(page);
    final safeSize = Validators.clampPageSize(pageSize ?? 50);

    final rows = await Message.db.find(
      session,
      where: (t) => t.conversationId.equals(conversationId),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: safeSize,
      offset: (safePage - 1) * safeSize,
    );
    return rows.reversed.toList();
  }

  /// Persists a message in PostgreSQL, broadcasts it over Serverpod's real-time
  /// stream channel, and sends a push/in-app notification to the recipient.
  Future<Message> sendMessage(
    Session session, {
    required int conversationId,
    required String messageText,
    String? imageUrl,
  }) async {
    final sender = await AuthGuard.requireProfile(session);
    final conv = await Conversation.db.findById(session, conversationId);
    if (conv == null) {
      throw BookLoopException(
        message: 'Conversation not found.',
        code: 'not_found',
      );
    }
    AuthGuard.requireParticipant(
      buyerId: conv.buyerId,
      sellerId: conv.sellerId,
      actor: sender,
    );

    final cleanImage = Validators.optionalTrimmed(imageUrl, maxLength: 500);
    final cleanText = messageText.trim();
    if (cleanText.isEmpty && cleanImage == null) {
      throw BookLoopException(
        message: 'Message text or image is required.',
        code: 'validation_error',
      );
    }
    if (cleanText.length > 2000) {
      throw BookLoopException(
        message: 'Message cannot exceed 2000 characters.',
        code: 'validation_error',
      );
    }

    final now = DateTime.now().toUtc();
    final saved = await session.db.transaction((transaction) async {
      final msg = await Message.db.insertRow(
        session,
        Message(
          conversationId: conversationId,
          senderId: sender.id!,
          messageText: cleanText.isEmpty ? '[Photo]' : cleanText,
          imageUrl: cleanImage,
          readAt: null,
          createdAt: now,
        ),
        transaction: transaction,
      );

      await Conversation.db.updateRow(
        session,
        conv.copyWith(
          lastMessageText: cleanText.isEmpty ? 'Photo' : cleanText,
          lastMessageAt: now,
        ),
        transaction: transaction,
      );
      return msg;
    });

    // Broadcast to real-time subscribers across the Serverpod cluster.
    await session.messages.postMessage(
      _channelName(conversationId),
      saved,
      global: true,
    );

    final recipientId = conv.buyerId == sender.id ? conv.sellerId : conv.buyerId;
    await NotificationService.notifyUser(
      session,
      userId: recipientId,
      title: 'New message from ${sender.name}',
      body: cleanText.isEmpty ? 'Sent a photo' : cleanText,
      type: 'message',
      referenceId: conversationId,
    );

    return saved;
  }

  /// Marks all incoming unread messages in a conversation as read.
  Future<int> markMessagesRead(Session session, int conversationId) async {
    final user = await AuthGuard.requireProfile(session);
    final conv = await Conversation.db.findById(session, conversationId);
    if (conv == null) {
      throw BookLoopException(
        message: 'Conversation not found.',
        code: 'not_found',
      );
    }
    AuthGuard.requireParticipant(
      buyerId: conv.buyerId,
      sellerId: conv.sellerId,
      actor: user,
    );

    final unread = await Message.db.find(
      session,
      where: (t) =>
          t.conversationId.equals(conversationId) &
          t.senderId.notEquals(user.id!) &
          t.readAt.equals(null),
    );
    if (unread.isEmpty) return 0;

    final now = DateTime.now().toUtc();
    for (final msg in unread) {
      await Message.db.updateRow(session, msg.copyWith(readAt: now));
    }
    return unread.length;
  }

  /// Real-time Serverpod streaming endpoint for live messages in a conversation.
  /// Strictly enforces buyer/seller membership before subscribing.
  Stream<Message> watchConversation(
    Session session,
    int conversationId,
  ) async* {
    final user = await AuthGuard.requireProfile(session);
    final conv = await Conversation.db.findById(session, conversationId);
    if (conv == null) {
      throw BookLoopException(
        message: 'Conversation not found.',
        code: 'not_found',
      );
    }
    AuthGuard.requireParticipant(
      buyerId: conv.buyerId,
      sellerId: conv.sellerId,
      actor: user,
    );

    yield* session.messages.createStream<Message>(
      _channelName(conversationId),
    );
  }
}
