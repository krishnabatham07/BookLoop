import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/client_provider.dart';

final listingDetailProvider = FutureProvider.family<ListingDetail, int>((
  ref,
  listingId,
) async {
  final client = ref.watch(clientProvider);
  return client.listing.getListingById(listingId);
});

final myListingsProvider = FutureProvider<List<ListingDetail>>((ref) async {
  final client = ref.watch(clientProvider);
  return client.listing.getMyListings();
});
