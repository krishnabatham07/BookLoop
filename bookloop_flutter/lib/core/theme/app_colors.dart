import 'package:flutter/material.dart';

/// Original BookLoop marketplace color palette.
/// Deep navy primary paired with vibrant emerald accent on clean light surfaces.
abstract final class AppColors {
  // Primary Brand — Deep Navy
  static const Color navy = Color(0xFF0F2942);
  static const Color navyLight = Color(0xFF1D4368);
  static const Color navyDark = Color(0xFF091A2B);
  static const Color navySoft = Color(0xFFEAF0F6);

  // Secondary Brand — Emerald Green
  static const Color emerald = Color(0xFF16A34A);
  static const Color emeraldDark = Color(0xFF15803D);
  static const Color emeraldSoft = Color(0xFFDCFCE7);

  // Neutrals
  static const Color background = Color(0xFFF6F8FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFF1F5F9);
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFEDF2F7);

  // Typography
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF94A3B8);

  // Semantic
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFD97706);
  static const Color warningSoft = Color(0xFFFEF3C7);
  static const Color error = Color(0xFFDC2626);
  static const Color errorSoft = Color(0xFFFEE2E2);
  static const Color info = Color(0xFF2563EB);
  static const Color infoSoft = Color(0xFFDBEAFE);
  static const Color purple = Color(0xFF7C3AED);
  static const Color purpleSoft = Color(0xFFEDE9FE);
}
