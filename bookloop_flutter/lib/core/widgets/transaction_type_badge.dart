import 'package:flutter/material.dart';

import '../constants/book_categories.dart';
import '../theme/app_colors.dart';

class TransactionTypeBadge extends StatelessWidget {
  final String transactionType;
  final bool compact;

  const TransactionTypeBadge({
    super.key,
    required this.transactionType,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg, IconData icon) = switch (transactionType) {
      'sell' => (AppColors.navy, Colors.white, Icons.shopping_bag_outlined),
      'rent' => (AppColors.emerald, Colors.white, Icons.schedule_rounded),
      'exchange' => (AppColors.purple, Colors.white, Icons.swap_horiz_rounded),
      'sell_or_exchange' => (
        AppColors.navyLight,
        Colors.white,
        Icons.auto_awesome_outlined,
      ),
      _ => (AppColors.navy, Colors.white, Icons.book_outlined),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 8,
        vertical: compact ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: compact ? 11 : 13, color: fg),
          const SizedBox(width: 4),
          Text(
            BookConstants.transactionTypeLabel(transactionType),
            style: TextStyle(
              color: fg,
              fontSize: compact ? 10 : 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
