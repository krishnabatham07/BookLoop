import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class BookLoopLogo extends StatelessWidget {
  final double iconSize;
  final double fontSize;
  final bool lightText;

  const BookLoopLogo({
    super.key,
    this.iconSize = 28,
    this.fontSize = 20,
    this.lightText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: iconSize + 8,
          height: iconSize + 8,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.navy, AppColors.navyLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.menu_book_rounded,
                color: Colors.white,
                size: iconSize * 0.72,
              ),
              Positioned(
                right: 3,
                bottom: 3,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: const BoxDecoration(
                    color: AppColors.emerald,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
            children: [
              TextSpan(
                text: 'Book',
                style: TextStyle(
                  color: lightText ? Colors.white : AppColors.navy,
                ),
              ),
              const TextSpan(
                text: 'Loop',
                style: TextStyle(color: AppColors.emerald),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
