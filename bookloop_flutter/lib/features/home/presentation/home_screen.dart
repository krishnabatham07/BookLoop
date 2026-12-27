import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/book_categories.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/book_listing_card.dart';
import '../../../core/widgets/book_search_bar.dart';
import '../../../core/widgets/bookloop_logo.dart';
import '../../../core/widgets/category_card.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../core/widgets/error_state_widget.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../../auth/providers/auth_provider.dart';
import '../../onboarding/providers/college_provider.dart';
import '../providers/home_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollCtrl.position.pixels >=
        _scrollCtrl.position.maxScrollExtent - 300) {
      ref.read(homeFeedProvider.notifier).loadMore();
    }
  }

  Future<void> _refreshAll() async {
    ref.invalidate(featuredListingsProvider);
    ref.invalidate(recommendedListingsProvider);
    ref.invalidate(unreadNotificationsCountProvider);
    await ref.read(homeFeedProvider.notifier).refresh();
  }

  Future<void> _showCollegePicker(BuildContext context) async {
    final colleges = await ref.read(collegesProvider.future);
    final selected = ref.read(selectedCollegeProvider);
    if (!context.mounted) return;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.65,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        expand: false,
        builder: (_, controller) => Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Row(
                children: [
                  Icon(Icons.school_rounded, color: AppColors.navy),
                  SizedBox(width: 8),
                  Text(
                    'Select Campus',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navy,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                controller: controller,
                children: [
                  ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: AppColors.navySoft,
                      child: Icon(Icons.public_rounded, color: AppColors.navy),
                    ),
                    title: const Text('All Campuses'),
                    subtitle: const Text('Browse books across all colleges'),
                    trailing: selected == null
                        ? const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.emerald,
                          )
                        : null,
                    onTap: () {
                      ref
                          .read(selectedCollegeProvider.notifier)
                          .selectCollege(null);
                      Navigator.pop(ctx);
                    },
                  ),
                  const Divider(),
                  for (final college in colleges)
                    ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: AppColors.navySoft,
                        child: Icon(
                          Icons.school_outlined,
                          color: AppColors.navy,
                        ),
                      ),
                      title: Text(college.name),
                      subtitle: Text(college.city),
                      trailing: selected?.id == college.id
                          ? const Icon(
                              Icons.check_circle_rounded,
                              color: AppColors.emerald,
                            )
                          : null,
                      onTap: () {
                        ref
                            .read(selectedCollegeProvider.notifier)
                            .selectCollege(college);
                        Navigator.pop(ctx);
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedCollege = ref.watch(selectedCollegeProvider);
    final feed = ref.watch(homeFeedProvider);
    final featuredAsync = ref.watch(featuredListingsProvider);
    final recommendedAsync = ref.watch(recommendedListingsProvider);
    final unreadCount =
        ref.watch(unreadNotificationsCountProvider).valueOrNull ?? 0;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: const BookLoopLogo(iconSize: 24, fontSize: 20),
        actions: [
          InkWell(
            onTap: () => _showCollegePicker(context),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 160),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.navySoft,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    size: 15,
                    color: AppColors.emerald,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      selectedCollege?.name ?? 'All Campuses',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.navy,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 16,
                    color: AppColors.navy,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 4),
          Stack(
            children: [
              IconButton(
                onPressed: () => context.push('/notifications'),
                icon: const Icon(Icons.notifications_none_rounded),
                tooltip: 'Notifications',
              ),
              if (unreadCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      unreadCount > 9 ? '9+' : '$unreadCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshAll,
        color: AppColors.emerald,
        child: CustomScrollView(
          controller: _scrollCtrl,
          slivers: [
            // Search Bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: BookSearchBar(
                  readOnly: true,
                  onTap: () => context.push('/search'),
                  onScanIsbn: () async {
                    final isbn = await context.push<String>('/scan-isbn');
                    if (isbn != null && isbn.isNotEmpty && context.mounted) {
                      context.push('/search?q=${Uri.encodeComponent(isbn)}');
                    }
                  },
                ),
              ),
            ),

            // Categories
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _SectionHeader(title: 'Browse Categories'),
                  SizedBox(
                    height: 102,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: BookConstants.categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final cat = BookConstants.categories[index];
                        return CategoryCard(
                          category: cat,
                          onTap: () => context.push(
                            '/search?category=${Uri.encodeComponent(cat.key)}',
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Featured Books
            featuredAsync.when(
              loading: () => const SliverToBoxAdapter(child: SizedBox.shrink()),
              error: (_, _) =>
                  const SliverToBoxAdapter(child: SizedBox.shrink()),
              data: (featured) {
                if (featured.isEmpty) {
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                }
                return SliverToBoxAdapter(
                  child: _HorizontalListingSection(
                    title: 'Featured on Campus',
                    items: featured,
                    onTapItem: (d) => context.push('/listing/${d.listing.id}'),
                    onToggleFav: (id) =>
                        ref.read(homeFeedProvider.notifier).toggleFavourite(id),
                  ),
                );
              },
            ),

            // Recommended Books
            recommendedAsync.when(
              loading: () => const SliverToBoxAdapter(child: SizedBox.shrink()),
              error: (_, _) =>
                  const SliverToBoxAdapter(child: SizedBox.shrink()),
              data: (recommended) {
                if (recommended.isEmpty) {
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                }
                return SliverToBoxAdapter(
                  child: _HorizontalListingSection(
                    title: 'Recommended for You',
                    items: recommended,
                    onTapItem: (d) => context.push('/listing/${d.listing.id}'),
                    onToggleFav: (id) =>
                        ref.read(homeFeedProvider.notifier).toggleFavourite(id),
                  ),
                );
              },
            ),

            // Recently Added Header
            SliverToBoxAdapter(
              child: _SectionHeader(
                title: 'Recently Added Books',
                actionLabel: 'See All',
                onAction: () => context.push('/search'),
              ),
            ),

            // Main Paginated Listing Grid
            if (feed.isLoading)
              const SliverToBoxAdapter(child: ListingGridSkeleton())
            else if (feed.error != null && feed.items.isEmpty)
              SliverToBoxAdapter(
                child: ErrorStateWidget(
                  error: feed.error!,
                  onRetry: _refreshAll,
                ),
              )
            else if (feed.items.isEmpty)
              SliverToBoxAdapter(
                child: EmptyStateWidget(
                  icon: Icons.auto_stories_outlined,
                  title: 'No Books Listed Yet',
                  message: selectedCollege != null
                      ? 'Be the first student at ${selectedCollege.name} to list a textbook!'
                      : 'No listings available right now. Post your used academic books!',
                  actionLabel: 'Sell a Book',
                  onAction: () => context.go('/sell'),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final detail = feed.items[index];
                      return BookListingCard(
                        title: detail.listing.title,
                        author: detail.book.author,
                        imageUrl: detail.images.isNotEmpty
                            ? detail.images.first.imageUrl
                            : null,
                        transactionType: detail.listing.transactionType,
                        condition: detail.listing.condition,
                        askingPrice: detail.listing.askingPrice,
                        rentalRate: detail.listing.rentalRate,
                        originalPrice: detail.listing.originalPrice,
                        collegeName: detail.college.name,
                        createdAt: detail.listing.createdAt,
                        status: detail.listing.status,
                        isFavourite: detail.isFavourite,
                        onTap: () =>
                            context.push('/listing/${detail.listing.id}'),
                        onToggleFavourite: () => ref
                            .read(homeFeedProvider.notifier)
                            .toggleFavourite(detail.listing.id!),
                      );
                    },
                    childCount: feed.items.length,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.64,
                  ),
                ),
              ),

            if (feed.isLoadingMore)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _SectionHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w800,
                color: AppColors.navy,
                letterSpacing: -0.2,
              ),
            ),
          ),
          if (actionLabel != null && onAction != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.emeraldDark,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              ),
              child: Text(
                actionLabel!,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
        ],
      ),
    );
  }
}

class _HorizontalListingSection extends StatelessWidget {
  final String title;
  final List<ListingDetail> items;
  final ValueChanged<ListingDetail> onTapItem;
  final ValueChanged<int> onToggleFav;

  const _HorizontalListingSection({
    required this.title,
    required this.items,
    required this.onTapItem,
    required this.onToggleFav,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(title: title),
        SizedBox(
          height: 256,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (_, index) {
              final d = items[index];
              return SizedBox(
                width: 166,
                child: BookListingCard(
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
                  onTap: () => onTapItem(d),
                  onToggleFavourite: () => onToggleFav(d.listing.id!),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
