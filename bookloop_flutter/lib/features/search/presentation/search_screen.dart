import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/book_categories.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/book_listing_card.dart';
import '../../../core/widgets/book_search_bar.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../core/widgets/error_state_widget.dart';
import '../../../core/widgets/filter_chip_widget.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../../auth/providers/auth_provider.dart';
import '../../onboarding/providers/college_provider.dart';
import '../providers/search_provider.dart';

class SearchScreen extends ConsumerStatefulWidget {
  final String? initialQuery;
  final String? initialCategory;

  const SearchScreen({
    super.key,
    this.initialQuery,
    this.initialCategory,
  });

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _searchCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _searchCtrl.text = widget.initialQuery ?? '';
    _scrollCtrl.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final selectedCollege = ref.read(selectedCollegeProvider);
      ref.read(searchProvider.notifier).search(
            query: widget.initialQuery ?? '',
            category: widget.initialCategory,
            clearCategory: widget.initialCategory == null,
            collegeId: selectedCollege?.id,
          );
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollCtrl.position.pixels >=
        _scrollCtrl.position.maxScrollExtent - 300) {
      ref.read(searchProvider.notifier).loadMore();
    }
  }

  void _onQueryChanged(String value) {
    setState(() {});
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 260), () {
      ref.read(searchProvider.notifier).fetchSuggestions(value);
    });
  }

  Future<void> _openFilterSheet() async {
    final current = ref.read(searchProvider);
    final colleges = await ref.read(collegesProvider.future);
    if (!mounted) return;

    int? collegeId = current.collegeId;
    String? category = current.category;
    String? branch = current.branch;
    int? semester = current.semester;
    String? condition = current.condition;
    String? txType = current.transactionType;
    final minCtrl = TextEditingController(
      text: current.minPrice?.toStringAsFixed(0) ?? '',
    );
    final maxCtrl = TextEditingController(
      text: current.maxPrice?.toStringAsFixed(0) ?? '',
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => DraggableScrollableSheet(
          initialChildSize: 0.82,
          minChildSize: 0.5,
          maxChildSize: 0.94,
          expand: false,
          builder: (_, scrollCtrl) => Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text(
                      'Filter Books',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.navy,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        setModalState(() {
                          collegeId = null;
                          category = null;
                          branch = null;
                          semester = null;
                          condition = null;
                          txType = null;
                          minCtrl.clear();
                          maxCtrl.clear();
                        });
                      },
                      child: const Text('Reset'),
                    ),
                  ],
                ),
                Expanded(
                  child: ListView(
                    controller: scrollCtrl,
                    children: [
                      const _FilterLabel('College'),
                      DropdownButtonFormField<int?>(
                        initialValue: collegeId,
                        isExpanded: true,
                        items: [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('All Campuses'),
                          ),
                          for (final c in colleges)
                            DropdownMenuItem(
                              value: c.id,
                              child: Text(
                                c.name,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (v) => setModalState(() => collegeId = v),
                      ),
                      const SizedBox(height: 14),
                      const _FilterLabel('Category'),
                      DropdownButtonFormField<String?>(
                        initialValue: category,
                        isExpanded: true,
                        items: [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('All Categories'),
                          ),
                          for (final c in BookConstants.categories)
                            DropdownMenuItem(
                              value: c.key,
                              child: Text(c.label),
                            ),
                        ],
                        onChanged: (v) => setModalState(() => category = v),
                      ),
                      const SizedBox(height: 14),
                      const _FilterLabel('Transaction Type'),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final t in BookConstants.transactionTypes)
                            BookFilterChip(
                              label: BookConstants.transactionTypeLabel(t),
                              selected: txType == t,
                              onTap: () => setModalState(
                                () => txType = txType == t ? null : t,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const _FilterLabel('Book Condition'),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final c in BookConstants.conditions)
                            BookFilterChip(
                              label: BookConstants.conditionLabel(c),
                              selected: condition == c,
                              onTap: () => setModalState(
                                () => condition = condition == c ? null : c,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const _FilterLabel('Price Range (INR)'),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: minCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Min ₹',
                                hintText: '0',
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: maxCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Max ₹',
                                hintText: '2000',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const _FilterLabel('Branch'),
                      DropdownButtonFormField<String?>(
                        initialValue: branch,
                        isExpanded: true,
                        items: [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('All Branches'),
                          ),
                          for (final b in BookConstants.branches)
                            DropdownMenuItem(value: b, child: Text(b)),
                        ],
                        onChanged: (v) => setModalState(() => branch = v),
                      ),
                      const SizedBox(height: 14),
                      const _FilterLabel('Semester'),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final s in BookConstants.semesters)
                            BookFilterChip(
                              label: 'Sem $s',
                              selected: semester == s,
                              onTap: () => setModalState(
                                () => semester = semester == s ? null : s,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () {
                    final minP = double.tryParse(minCtrl.text.trim());
                    final maxP = double.tryParse(maxCtrl.text.trim());
                    Navigator.pop(ctx);
                    ref.read(searchProvider.notifier).search(
                          collegeId: collegeId,
                          clearCollege: collegeId == null,
                          category: category,
                          clearCategory: category == null,
                          branch: branch,
                          clearBranch: branch == null,
                          semester: semester,
                          clearSemester: semester == null,
                          condition: condition,
                          clearCondition: condition == null,
                          transactionType: txType,
                          clearTransactionType: txType == null,
                          minPrice: minP,
                          maxPrice: maxP,
                          clearPrice: minP == null && maxP == null,
                        );
                  },
                  child: const Text('Apply Filters'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Academic Books'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort_rounded),
            tooltip: 'Sort listings',
            initialValue: state.sortBy,
            onSelected: (sort) =>
                ref.read(searchProvider.notifier).search(sortBy: sort),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'recent', child: Text('Recently Listed')),
              PopupMenuItem(
                value: 'price_asc',
                child: Text('Price: Low to High'),
              ),
              PopupMenuItem(
                value: 'price_desc',
                child: Text('Price: High to Low'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            child: BookSearchBar(
              controller: _searchCtrl,
              autofocus: widget.initialQuery == null &&
                  widget.initialCategory == null,
              onChanged: _onQueryChanged,
              onSubmitted: (q) =>
                  ref.read(searchProvider.notifier).search(query: q),
              onClear: () {
                _searchCtrl.clear();
                setState(() {});
                ref.read(searchProvider.notifier).search(query: '');
              },
              onScanIsbn: () async {
                final isbn = await context.push<String>('/scan-isbn');
                if (isbn != null && isbn.isNotEmpty) {
                  _searchCtrl.text = isbn;
                  setState(() {});
                  await ref.read(searchProvider.notifier).search(query: isbn);
                }
              },
            ),
          ),

          // Autocomplete suggestions
          if (state.suggestions.isNotEmpty)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final s in state.suggestions.take(5))
                    ListTile(
                      dense: true,
                      leading: const Icon(
                        Icons.search_rounded,
                        size: 18,
                        color: AppColors.textMuted,
                      ),
                      title: Text(s, maxLines: 1, overflow: TextOverflow.ellipsis),
                      onTap: () {
                        _searchCtrl.text = s;
                        ref.read(searchProvider.notifier).search(query: s);
                      },
                    ),
                ],
              ),
            ),

          // Quick Filter Bar
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                BookFilterChip(
                  label: state.activeFilterCount > 0
                      ? 'Filters (${state.activeFilterCount})'
                      : 'Filters',
                  icon: Icons.tune_rounded,
                  selected: state.activeFilterCount > 0,
                  onTap: _openFilterSheet,
                ),
                const SizedBox(width: 8),
                for (final t in BookConstants.transactionTypes) ...[
                  BookFilterChip(
                    label: BookConstants.transactionTypeLabel(t),
                    selected: state.transactionType == t,
                    onTap: () => ref.read(searchProvider.notifier).search(
                          transactionType: state.transactionType == t ? null : t,
                          clearTransactionType: state.transactionType == t,
                        ),
                  ),
                  const SizedBox(width: 8),
                ],
                if (state.activeFilterCount > 0)
                  TextButton(
                    onPressed: () =>
                        ref.read(searchProvider.notifier).resetFilters(),
                    child: const Text('Clear all'),
                  ),
              ],
            ),
          ),

          // Recent Searches
          if (state.recentSearches.isNotEmpty && _searchCtrl.text.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: Row(
                children: [
                  const Text(
                    'Recent:',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final term in state.recentSearches)
                            Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: ActionChip(
                                label: Text(
                                  term,
                                  style: const TextStyle(fontSize: 12),
                                ),
                                visualDensity: VisualDensity.compact,
                                onPressed: () {
                                  _searchCtrl.text = term;
                                  ref
                                      .read(searchProvider.notifier)
                                      .search(query: term);
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                    tooltip: 'Clear recent searches',
                    onPressed: () => ref
                        .read(searchProvider.notifier)
                        .clearRecentSearches(),
                  ),
                ],
              ),
            ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 4),
            child: Row(
              children: [
                Text(
                  '${state.totalCount} book${state.totalCount == 1 ? '' : 's'} found',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
                if (state.category != null) ...[
                  const SizedBox(width: 8),
                  Chip(
                    label: Text(state.category!, style: const TextStyle(fontSize: 11)),
                    visualDensity: VisualDensity.compact,
                    onDeleted: () => ref
                        .read(searchProvider.notifier)
                        .search(clearCategory: true),
                  ),
                ],
              ],
            ),
          ),

          Expanded(
            child: state.isLoading
                ? const ListingGridSkeleton()
                : state.error != null
                ? ErrorStateWidget(
                    error: state.error!,
                    onRetry: () => ref.read(searchProvider.notifier).search(),
                  )
                : state.items.isEmpty
                ? EmptyStateWidget(
                    icon: Icons.search_off_rounded,
                    title: 'No Matching Books',
                    message:
                        'Try adjusting your search keywords, price range, or campus filters.',
                    actionLabel: 'Reset Filters',
                    onAction: () {
                      _searchCtrl.clear();
                      ref.read(searchProvider.notifier).search(
                            query: '',
                            clearCollege: true,
                            clearCategory: true,
                            clearBranch: true,
                            clearSemester: true,
                            clearCondition: true,
                            clearTransactionType: true,
                            clearPrice: true,
                          );
                    },
                  )
                : GridView.builder(
                    controller: _scrollCtrl,
                    padding: const EdgeInsets.all(16),
                    itemCount:
                        state.items.length + (state.isLoadingMore ? 1 : 0),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.64,
                        ),
                    itemBuilder: (context, index) {
                      if (index >= state.items.length) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final d = state.items[index];
                      return BookListingCard(
                        title: d.listing.title,
                        author: d.book.author,
                        imageUrl: d.images.isNotEmpty
                            ? d.images.first.imageUrl
                            : null,
                        transactionType: d.listing.transactionType,
                        condition: d.listing.condition,
                        askingPrice: d.listing.askingPrice,
                        rentalRate: d.listing.rentalRate,
                        originalPrice: d.listing.originalPrice,
                        collegeName: d.college.name,
                        createdAt: d.listing.createdAt,
                        status: d.listing.status,
                        isFavourite: d.isFavourite,
                        onTap: () => context.push('/listing/${d.listing.id}'),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterLabel extends StatelessWidget {
  final String text;
  const _FilterLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppColors.navy,
        ),
      ),
    );
  }
}
