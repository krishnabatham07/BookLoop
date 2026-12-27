import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/book_listing_card.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../core/widgets/error_state_widget.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../providers/listing_provider.dart';

class MyListingsScreen extends ConsumerWidget {
  const MyListingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listingsAsync = ref.watch(myListingsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Ads')),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(myListingsProvider),
        child: listingsAsync.when(
          loading: () => const ListingGridSkeleton(),
          error: (err, _) => ErrorStateWidget(
            error: err,
            onRetry: () => ref.invalidate(myListingsProvider),
          ),
          data: (items) {
            if (items.isEmpty) {
              return EmptyStateWidget(
                icon: Icons.library_add_outlined,
                title: 'No Ads Published Yet',
                message:
                    'Turn your old semester textbooks into cash or exchange them for next semester books.',
                actionLabel: 'Post a Book',
                onAction: () => context.go('/sell'),
              );
            }
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.64,
              ),
              itemBuilder: (_, index) {
                final d = items[index];
                return BookListingCard(
                  title: d.listing.title,
                  author: d.book.author,
                  imageUrl: d.images.isNotEmpty ? d.images.first.imageUrl : null,
                  transactionType: d.listing.transactionType,
                  condition: d.listing.condition,
                  askingPrice: d.listing.askingPrice,
                  rentalRate: d.listing.rentalRate,
                  originalPrice: d.listing.originalPrice,
                  collegeName: d.college.name,
                  createdAt: d.listing.createdAt,
                  status: d.listing.status,
                  onTap: () => context.push('/listing/${d.listing.id}'),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
