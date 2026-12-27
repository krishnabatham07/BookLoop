import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class VerificationBadge extends StatelessWidget {
  final String status;
  final bool showLabel;

  const VerificationBadge({
    super.key,
    required this.status,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool verified = status == 'verified';
    final bool pending = status == 'pending';

    final Color color = verified
        ? AppColors.emerald
        : pending
        ? AppColors.warning
        : AppColors.textMuted;
    final Color bg = verified
        ? AppColors.emeraldSoft
        : pending
        ? AppColors.warningSoft
        : AppColors.surfaceAlt;
    final IconData icon = verified
        ? Icons.verified_rounded
        : pending
        ? Icons.hourglass_top_rounded
        : Icons.info_outline_rounded;
    final String label = verified
        ? 'Verified Student'
        : pending
        ? 'Verification Pending'
        : 'Unverified';

    if (!showLabel) {
      return Icon(icon, size: 16, color: color);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
