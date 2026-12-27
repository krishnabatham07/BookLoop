import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class CollegeBadge extends StatelessWidget {
  final String collegeName;
  final bool compact;

  const CollegeBadge({
    super.key,
    required this.collegeName,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: AppColors.navySoft,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.school_rounded,
            size: compact ? 12 : 14,
            color: AppColors.navy,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              collegeName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.navy,
                fontSize: compact ? 11 : 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
