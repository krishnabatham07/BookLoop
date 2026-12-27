import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../utils/formatters.dart';

class PriceLabel extends StatelessWidget {
  final String transactionType;
  final double? askingPrice;
  final double? rentalRate;
  final double? originalPrice;
  final bool large;

  const PriceLabel({
    super.key,
    required this.transactionType,
    this.askingPrice,
    this.rentalRate,
    this.originalPrice,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    String primaryText;
    String? suffix;

    if (transactionType == 'rent') {
      primaryText = AppFormatters.formatInr(rentalRate ?? askingPrice);
      suffix = '/term';
    } else if (transactionType == 'exchange') {
      primaryText = 'Exchange';
    } else {
      primaryText = AppFormatters.formatInr(askingPrice);
    }

    final showDiscount =
        transactionType != 'exchange' &&
        originalPrice != null &&
        askingPrice != null &&
        originalPrice! > askingPrice! &&
        originalPrice! > 0;
    final discountPct = showDiscount
        ? (((originalPrice! - askingPrice!) / originalPrice!) * 100).round()
        : 0;

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 6,
      runSpacing: 2,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              primaryText,
              style: TextStyle(
                fontSize: large ? 24 : 16,
                fontWeight: FontWeight.w800,
                color: transactionType == 'exchange'
                    ? AppColors.purple
                    : AppColors.navy,
                letterSpacing: -0.4,
              ),
            ),
            if (suffix != null)
              Text(
                suffix,
                style: TextStyle(
                  fontSize: large ? 13 : 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
          ],
        ),
        if (showDiscount && originalPrice != null) ...[
          Text(
            AppFormatters.formatInr(originalPrice),
            style: TextStyle(
              fontSize: large ? 14 : 11,
              color: AppColors.textMuted,
              decoration: TextDecoration.lineThrough,
            ),
          ),
          if (discountPct > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: AppColors.emeraldSoft,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '$discountPct% off',
                style: TextStyle(
                  fontSize: large ? 11 : 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.emeraldDark,
                ),
              ),
            ),
        ],
      ],
    );
  }
}
