import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/client_provider.dart';

final favouritesProvider = FutureProvider<PaginatedListings>((ref) async {
  final client = ref.watch(clientProvider);
  return client.favourite.getMyFavourites(page: 1, pageSize: 50);
});
