import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/client_provider.dart';

final conversationsProvider = FutureProvider<List<ConversationSummary>>((
  ref,
) async {
  final client = ref.watch(clientProvider);
  return client.chat.getConversations();
});
