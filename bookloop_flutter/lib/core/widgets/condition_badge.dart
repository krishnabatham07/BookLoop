import 'package:flutter/material.dart';

import '../constants/book_categories.dart';
import '../theme/app_colors.dart';

class ConditionBadge extends StatelessWidget {
  final String condition;
  final bool compact;

  const ConditionBadge({
    super.key,
    required this.condition,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg) = switch (condition) {
      'like_new' => (AppColors.emeraldSoft, AppColors.emeraldDark),
      'good' => (AppColors.infoSoft, AppColors.info),
      'fair' => (AppColors.warningSoft, AppColors.warning),
      'heavily_used' => (AppColors.surfaceAlt, AppColors.textSecondary),
      _ => (AppColors.surfaceAlt, AppColors.textSecondary),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 8,
        vertical: compact ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        BookConstants.conditionLabel(condition),
        style: TextStyle(
          color: fg,
          fontSize: compact ? 10 : 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
