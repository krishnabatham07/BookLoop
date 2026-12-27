import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/client_provider.dart';
import '../../../core/widgets/book_listing_card.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../core/widgets/error_state_widget.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../../home/providers/home_provider.dart';
import '../providers/favourites_provider.dart';

class FavouritesScreen extends ConsumerWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favsAsync = ref.watch(favouritesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Books')),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(favouritesProvider),
        child: favsAsync.when(
          loading: () => const ListingGridSkeleton(),
          error: (err, _) => ErrorStateWidget(
            error: err,
            onRetry: () => ref.invalidate(favouritesProvider),
          ),
          data: (page) {
            if (page.items.isEmpty) {
              return EmptyStateWidget(
                icon: Icons.favorite_border_rounded,
                title: 'No Saved Books Yet',
                message:
                    'Tap the heart icon on any textbook to shortlist it for quick comparison.',
                actionLabel: 'Browse Campus Books',
                onAction: () => context.go('/home'),
              );
            }
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: page.items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.64,
              ),
              itemBuilder: (_, index) {
                final d = page.items[index];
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
                  isFavourite: true,
                  onTap: () => context.push('/listing/${d.listing.id}'),
                  onToggleFavourite: () async {
                    await ref
                        .read(clientProvider)
                        .favourite
                        .removeFavourite(d.listing.id!);
                    ref.invalidate(favouritesProvider);
                    await ref.read(homeFeedProvider.notifier).refresh();
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
