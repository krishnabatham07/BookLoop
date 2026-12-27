import 'package:bookloop_client/bookloop_client.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/client_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/book_listing_card.dart';
import '../../../core/widgets/college_badge.dart';
import '../../../core/widgets/error_state_widget.dart';
import '../../../core/widgets/verification_badge.dart';

final sellerProfileProvider = FutureProvider.family<SellerProfileSummary, int>((
  ref,
  userId,
) async {
  final client = ref.watch(clientProvider);
  return client.profile.getSellerProfile(userId);
});

final sellerReviewsProvider = FutureProvider.family<List<Review>, int>((
  ref,
  userId,
) async {
  final client = ref.watch(clientProvider);
  return client.review.getReviews(userId);
});

class SellerProfileScreen extends ConsumerWidget {
  final int userId;

  const SellerProfileScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sellerAsync = ref.watch(sellerProfileProvider(userId));
    final reviewsAsync = ref.watch(sellerReviewsProvider(userId));

    return Scaffold(
      appBar: AppBar(title: const Text('Student Profile')),
      body: sellerAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => ErrorStateWidget(
          error: err,
          onRetry: () => ref.invalidate(sellerProfileProvider(userId)),
        ),
        data: (summary) {
          final p = summary.profile;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: AppColors.navySoft,
                            backgroundImage: p.profileImage != null &&
                                    p.profileImage!.isNotEmpty
                                ? CachedNetworkImageProvider(p.profileImage!)
                                : null,
                            child: p.profileImage == null ||
                                    p.profileImage!.isEmpty
                                ? Text(
                                    p.name.isNotEmpty
                                        ? p.name[0].toUpperCase()
                                        : 'S',
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.navy,
                                    ),
                                  )
                                : null,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  p.name,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.navy,
                                  ),
                                ),
                                if (p.branch != null)
                                  Text(
                                    '${p.branch} • ${p.academicYear ?? ""}',
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                const SizedBox(height: 6),
                                VerificationBadge(status: p.verificationStatus),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (summary.college != null) ...[
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: CollegeBadge(collegeName: summary.college!.name),
                        ),
                      ],
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _StatCol(
                            value: summary.reviewCount > 0
                                ? '${summary.averageRating.toStringAsFixed(1)} ★'
                                : 'New',
                            label: '${summary.reviewCount} Reviews',
                          ),
                          _StatCol(
                            value: '${summary.activeListingsCount}',
                            label: 'Active Books',
                          ),
                          _StatCol(
                            value: '${summary.completedDealsCount}',
                            label: 'Deals Done',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                const Text(
                  'Active Listings',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(height: 10),
                if (summary.listings.isEmpty)
                  const Text(
                    'No active book listings right now.',
                    style: TextStyle(color: AppColors.textSecondary),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: summary.listings.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.64,
                        ),
                    itemBuilder: (_, idx) {
                      final d = summary.listings[idx];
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

                const SizedBox(height: 20),
                const Text(
                  'Student Reviews',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(height: 10),
                reviewsAsync.when(
                  loading: () => const LinearProgressIndicator(),
                  error: (_, _) => const SizedBox.shrink(),
                  data: (reviews) {
                    if (reviews.isEmpty) {
                      return const Text(
                        'No reviews yet.',
                        style: TextStyle(color: AppColors.textSecondary),
                      );
                    }
                    return Column(
                      children: [
                        for (final r in reviews)
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    for (var i = 0; i < r.rating; i++)
                                      const Icon(
                                        Icons.star_rounded,
                                        size: 16,
                                        color: AppColors.warning,
                                      ),
                                  ],
                                ),
                                if (r.comment != null &&
                                    r.comment!.isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    r.comment!,
                                    style: const TextStyle(fontSize: 13.5),
                                  ),
                                ],
                              ],
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StatCol extends StatelessWidget {
  final String value;
  final String label;
  const _StatCol({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}
