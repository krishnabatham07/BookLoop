import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/client_provider.dart';
import '../../auth/providers/auth_provider.dart';

final featuredListingsProvider = FutureProvider<List<ListingDetail>>((
  ref,
) async {
  final client = ref.watch(clientProvider);
  final college = ref.watch(selectedCollegeProvider);
  return client.listing.getFeaturedListings(
    collegeId: college?.id,
    limit: 8,
  );
});

final recommendedListingsProvider = FutureProvider<List<ListingDetail>>((
  ref,
) async {
  final client = ref.watch(clientProvider);
  final college = ref.watch(selectedCollegeProvider);
  return client.listing.getRecommendedListings(
    collegeId: college?.id,
    limit: 8,
  );
});

class HomeFeedState {
  final List<ListingDetail> items;
  final int page;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final Object? error;

  const HomeFeedState({
    this.items = const [],
    this.page = 1,
    this.hasMore = true,
    this.isLoading = true,
    this.isLoadingMore = false,
    this.error,
  });

  HomeFeedState copyWith({
    List<ListingDetail>? items,
    int? page,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
  }) {
    return HomeFeedState(
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class HomeFeedNotifier extends StateNotifier<HomeFeedState> {
  final Client _client;
  final int? _collegeId;

  HomeFeedNotifier(this._client, this._collegeId)
    : super(const HomeFeedState()) {
    refresh();
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final result = await _client.listing.getListings(
        collegeId: _collegeId,
        sortBy: 'recent',
        page: 1,
        pageSize: 14,
      );
      state = HomeFeedState(
        items: result.items,
        page: 1,
        hasMore: result.hasMore,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e);
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) return;
    state = state.copyWith(isLoadingMore: true);
    try {
      final nextPage = state.page + 1;
      final result = await _client.listing.getListings(
        collegeId: _collegeId,
        sortBy: 'recent',
        page: nextPage,
        pageSize: 14,
      );
      state = state.copyWith(
        items: [...state.items, ...result.items],
        page: nextPage,
        hasMore: result.hasMore,
        isLoadingMore: false,
      );
    } catch (_) {
      state = state.copyWith(isLoadingMore: false);
    }
  }

  Future<void> toggleFavourite(int listingId) async {
    final idx = state.items.indexWhere((i) => i.listing.id == listingId);
    if (idx == -1) return;
    final current = state.items[idx];
    final nextFav = !current.isFavourite;

    final optimistic = [...state.items];
    optimistic[idx] = current.copyWith(isFavourite: nextFav);
    state = state.copyWith(items: optimistic);

    try {
      if (nextFav) {
        await _client.favourite.addFavourite(listingId);
      } else {
        await _client.favourite.removeFavourite(listingId);
      }
    } catch (_) {
      // Revert on failure.
      final reverted = [...state.items];
      reverted[idx] = current;
      state = state.copyWith(items: reverted);
    }
  }
}

final homeFeedProvider =
    StateNotifierProvider<HomeFeedNotifier, HomeFeedState>((ref) {
      final client = ref.watch(clientProvider);
      final college = ref.watch(selectedCollegeProvider);
      return HomeFeedNotifier(client, college?.id);
    });

final unreadNotificationsCountProvider = FutureProvider<int>((ref) async {
  final client = ref.watch(clientProvider);
  final auth = ref.watch(authStateProvider);
  if (!auth.isAuthenticated || auth.profile == null) return 0;
  return client.notification.getUnreadCount();
});
