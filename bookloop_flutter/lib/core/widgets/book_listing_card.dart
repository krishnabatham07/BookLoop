import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../utils/formatters.dart';
import 'college_badge.dart';
import 'condition_badge.dart';
import 'price_label.dart';
import 'transaction_type_badge.dart';

class BookListingCard extends StatelessWidget {
  final String title;
  final String author;
  final String? imageUrl;
  final String transactionType;
  final String condition;
  final double? askingPrice;
  final double? rentalRate;
  final double? originalPrice;
  final String? collegeName;
  final DateTime createdAt;
  final String status;
  final bool isFavourite;
  final VoidCallback onTap;
  final VoidCallback? onToggleFavourite;

  const BookListingCard({
    super.key,
    required this.title,
    required this.author,
    this.imageUrl,
    required this.transactionType,
    required this.condition,
    this.askingPrice,
    this.rentalRate,
    this.originalPrice,
    this.collegeName,
    required this.createdAt,
    this.status = 'available',
    this.isFavourite = false,
    required this.onTap,
    this.onToggleFavourite,
  });

  @override
  Widget build(BuildContext context) {
    final bool isUnavailable = status != 'available';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: AppColors.navy.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book Cover / Photograph
            Expanded(
              flex: 11,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (imageUrl != null && imageUrl!.isNotEmpty)
                    CachedNetworkImage(
                      imageUrl: imageUrl!,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => Container(
                        color: AppColors.surfaceAlt,
                        child: const Center(
                          child: Icon(
                            Icons.menu_book_rounded,
                            color: AppColors.textMuted,
                            size: 32,
                          ),
                        ),
                      ),
                      errorWidget: (_, _, _) => _PlaceholderBookCover(
                        title: title,
                      ),
                    )
                  else
                    _PlaceholderBookCover(title: title),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: TransactionTypeBadge(
                      transactionType: transactionType,
                      compact: true,
                    ),
                  ),
                  if (onToggleFavourite != null)
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Material(
                        color: Colors.white.withValues(alpha: 0.92),
                        shape: const CircleBorder(),
                        child: InkWell(
                          onTap: onToggleFavourite,
                          customBorder: const CircleBorder(),
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              isFavourite
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              size: 18,
                              color: isFavourite
                                  ? AppColors.error
                                  : AppColors.navy,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (isUnavailable)
                    Positioned.fill(
                      child: Container(
                        color: AppColors.navyDark.withValues(alpha: 0.58),
                        alignment: Alignment.center,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            status.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navy,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // Listing metadata
            Expanded(
              flex: 10,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PriceLabel(
                      transactionType: transactionType,
                      askingPrice: askingPrice,
                      rentalRate: rentalRate,
                      originalPrice: originalPrice,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        ConditionBadge(condition: condition, compact: true),
                        const Spacer(),
                        Text(
                          AppFormatters.relativeTime(createdAt),
                          style: const TextStyle(
                            fontSize: 10.5,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                    if (collegeName != null && collegeName!.isNotEmpty) ...[
                      const SizedBox(height: 5),
                      CollegeBadge(collegeName: collegeName!, compact: true),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceholderBookCover extends StatelessWidget {
  final String title;

  const _PlaceholderBookCover({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.navySoft, Color(0xFFDCE6F2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.auto_stories_rounded,
            size: 34,
            color: AppColors.navyLight,
          ),
          const SizedBox(height: 6),
          Text(
            title,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.navy,
            ),
          ),
        ],
      ),
    );
  }
}
