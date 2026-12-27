import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/client_provider.dart';

class SearchState {
  final String query;
  final int? collegeId;
  final String? category;
  final String? branch;
  final int? semester;
  final String? condition;
  final String? transactionType;
  final double? minPrice;
  final double? maxPrice;
  final String sortBy;
  final List<ListingDetail> items;
  final int totalCount;
  final int page;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final Object? error;
  final List<String> suggestions;
  final List<String> recentSearches;

  const SearchState({
    this.query = '',
    this.collegeId,
    this.category,
    this.branch,
    this.semester,
    this.condition,
    this.transactionType,
    this.minPrice,
    this.maxPrice,
    this.sortBy = 'recent',
    this.items = const [],
    this.totalCount = 0,
    this.page = 1,
    this.hasMore = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.suggestions = const [],
    this.recentSearches = const [],
  });

  int get activeFilterCount {
    var count = 0;
    if (collegeId != null) count++;
    if (category != null) count++;
    if (branch != null) count++;
    if (semester != null) count++;
    if (condition != null) count++;
    if (transactionType != null) count++;
    if (minPrice != null || maxPrice != null) count++;
    return count;
  }

  SearchState copyWith({
    String? query,
    int? collegeId,
    bool clearCollege = false,
    String? category,
    bool clearCategory = false,
    String? branch,
    bool clearBranch = false,
    int? semester,
    bool clearSemester = false,
    String? condition,
    bool clearCondition = false,
    String? transactionType,
    bool clearTransactionType = false,
    double? minPrice,
    double? maxPrice,
    bool clearPrice = false,
    String? sortBy,
    List<ListingDetail>? items,
    int? totalCount,
    int? page,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
    List<String>? suggestions,
    List<String>? recentSearches,
  }) {
    return SearchState(
      query: query ?? this.query,
      collegeId: clearCollege ? null : (collegeId ?? this.collegeId),
      category: clearCategory ? null : (category ?? this.category),
      branch: clearBranch ? null : (branch ?? this.branch),
      semester: clearSemester ? null : (semester ?? this.semester),
      condition: clearCondition ? null : (condition ?? this.condition),
      transactionType: clearTransactionType
          ? null
          : (transactionType ?? this.transactionType),
      minPrice: clearPrice ? null : (minPrice ?? this.minPrice),
      maxPrice: clearPrice ? null : (maxPrice ?? this.maxPrice),
      sortBy: sortBy ?? this.sortBy,
      items: items ?? this.items,
      totalCount: totalCount ?? this.totalCount,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
      suggestions: suggestions ?? this.suggestions,
      recentSearches: recentSearches ?? this.recentSearches,
    );
  }
}

class SearchNotifier extends StateNotifier<SearchState> {
  static const _recentKey = 'recent_book_searches';
  final Client _client;

  SearchNotifier(this._client) : super(const SearchState()) {
    _loadRecentSearches();
  }

  Future<void> _loadRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_recentKey) ?? const [];
    state = state.copyWith(recentSearches: saved);
  }

  Future<void> _saveRecentSearch(String term) async {
    final clean = term.trim();
    if (clean.isEmpty) return;
    final next = [
      clean,
      ...state.recentSearches.where((s) => s.toLowerCase() != clean.toLowerCase()),
    ].take(8).toList();
    state = state.copyWith(recentSearches: next);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_recentKey, next);
  }

  Future<void> clearRecentSearches() async {
    state = state.copyWith(recentSearches: const []);
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_recentKey);
  }

  Future<void> fetchSuggestions(String prefix) async {
    final trimmed = prefix.trim();
    if (trimmed.length < 2) {
      state = state.copyWith(suggestions: const []);
      return;
    }
    try {
      final list = await _client.search.getSuggestions(
        trimmed,
        collegeId: state.collegeId,
      );
      state = state.copyWith(suggestions: list);
    } catch (_) {}
  }

  Future<void> search({
    String? query,
    int? collegeId,
    bool clearCollege = false,
    String? category,
    bool clearCategory = false,
    String? branch,
    bool clearBranch = false,
    int? semester,
    bool clearSemester = false,
    String? condition,
    bool clearCondition = false,
    String? transactionType,
    bool clearTransactionType = false,
    double? minPrice,
    double? maxPrice,
    bool clearPrice = false,
    String? sortBy,
  }) async {
    state = state.copyWith(
      query: query,
      collegeId: collegeId,
      clearCollege: clearCollege,
      category: category,
      clearCategory: clearCategory,
      branch: branch,
      clearBranch: clearBranch,
      semester: semester,
      clearSemester: clearSemester,
      condition: condition,
      clearCondition: clearCondition,
      transactionType: transactionType,
      clearTransactionType: clearTransactionType,
      minPrice: minPrice,
      maxPrice: maxPrice,
      clearPrice: clearPrice,
      sortBy: sortBy,
      isLoading: true,
      clearError: true,
      suggestions: const [],
    );

    if (state.query.trim().isNotEmpty) {
      await _saveRecentSearch(state.query);
    }

    try {
      final result = await _client.search.searchBooks(
        query: state.query.isEmpty ? null : state.query,
        collegeId: state.collegeId,
        category: state.category,
        branch: state.branch,
        semester: state.semester,
        condition: state.condition,
        transactionType: state.transactionType,
        minPrice: state.minPrice,
        maxPrice: state.maxPrice,
        sortBy: state.sortBy,
        page: 1,
        pageSize: 16,
      );
      state = state.copyWith(
        items: result.items,
        totalCount: result.totalCount,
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
      final result = await _client.search.searchBooks(
        query: state.query.isEmpty ? null : state.query,
        collegeId: state.collegeId,
        category: state.category,
        branch: state.branch,
        semester: state.semester,
        condition: state.condition,
        transactionType: state.transactionType,
        minPrice: state.minPrice,
        maxPrice: state.maxPrice,
        sortBy: state.sortBy,
        page: nextPage,
        pageSize: 16,
      );
      state = state.copyWith(
        items: [...state.items, ...result.items],
        totalCount: result.totalCount,
        page: nextPage,
        hasMore: result.hasMore,
        isLoadingMore: false,
      );
    } catch (_) {
      state = state.copyWith(isLoadingMore: false);
    }
  }

  Future<void> resetFilters() {
    return search(
      clearCollege: true,
      clearCategory: true,
      clearBranch: true,
      clearSemester: true,
      clearCondition: true,
      clearTransactionType: true,
      clearPrice: true,
      sortBy: 'recent',
    );
  }
}

final searchProvider = StateNotifierProvider<SearchNotifier, SearchState>((
  ref,
) {
  final client = ref.watch(clientProvider);
  return SearchNotifier(client);
});
