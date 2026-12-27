import 'package:flutter/material.dart';

class BookCategoryMeta {
  final String key;
  final String label;
  final IconData icon;
  final Color tint;

  const BookCategoryMeta({
    required this.key,
    required this.label,
    required this.icon,
    required this.tint,
  });
}

abstract final class BookConstants {
  static const List<BookCategoryMeta> categories = [
    BookCategoryMeta(
      key: 'Engineering',
      label: 'Engineering',
      icon: Icons.precision_manufacturing_outlined,
      tint: Color(0xFF1D4ED8),
    ),
    BookCategoryMeta(
      key: 'Computer Science',
      label: 'Computer Science',
      icon: Icons.computer_outlined,
      tint: Color(0xFF0F766E),
    ),
    BookCategoryMeta(
      key: 'Medical',
      label: 'Medical',
      icon: Icons.medical_services_outlined,
      tint: Color(0xFFDC2626),
    ),
    BookCategoryMeta(
      key: 'Commerce',
      label: 'Commerce',
      icon: Icons.account_balance_outlined,
      tint: Color(0xFFB45309),
    ),
    BookCategoryMeta(
      key: 'Science',
      label: 'Science',
      icon: Icons.science_outlined,
      tint: Color(0xFF7C3AED),
    ),
    BookCategoryMeta(
      key: 'Arts',
      label: 'Arts',
      icon: Icons.palette_outlined,
      tint: Color(0xFFDB2777),
    ),
    BookCategoryMeta(
      key: 'Competitive Exams',
      label: 'Competitive Exams',
      icon: Icons.emoji_events_outlined,
      tint: Color(0xFF15803D),
    ),
    BookCategoryMeta(
      key: 'School Books',
      label: 'School Books',
      icon: Icons.menu_book_outlined,
      tint: Color(0xFF0369A1),
    ),
    BookCategoryMeta(
      key: 'Other Academic Books',
      label: 'Other Academic',
      icon: Icons.library_books_outlined,
      tint: Color(0xFF475569),
    ),
  ];

  static const List<String> conditions = [
    'like_new',
    'good',
    'fair',
    'heavily_used',
  ];

  static String conditionLabel(String value) {
    switch (value) {
      case 'like_new':
        return 'Like New';
      case 'good':
        return 'Good';
      case 'fair':
        return 'Fair';
      case 'heavily_used':
        return 'Well Used';
      default:
        return value;
    }
  }

  static const List<String> transactionTypes = [
    'sell',
    'rent',
    'exchange',
    'sell_or_exchange',
  ];

  static String transactionTypeLabel(String value) {
    switch (value) {
      case 'sell':
        return 'Buy';
      case 'rent':
        return 'Rent';
      case 'exchange':
        return 'Exchange';
      case 'sell_or_exchange':
        return 'Buy / Exchange';
      default:
        return value;
    }
  }

  static const List<String> branches = [
    'Computer Science & Engineering',
    'Information Technology',
    'Electronics & Communication',
    'Electrical Engineering',
    'Mechanical Engineering',
    'Civil Engineering',
    'Biotechnology',
    'MBBS / Medicine',
    'Pharmacy',
    'B.Com / Finance',
    'BBA / Management',
    'Physics / Chemistry / Maths',
    'Humanities & Arts',
    'Law',
    'Other',
  ];

  static const List<String> academicYears = [
    '1st Year',
    '2nd Year',
    '3rd Year',
    '4th Year',
    '5th Year',
    'Postgraduate',
  ];

  static const List<int> semesters = [1, 2, 3, 4, 5, 6, 7, 8];

  static const List<String> reportReasons = [
    'Fake or misleading listing',
    'Counterfeit / pirated book',
    'Inappropriate content',
    'Suspicious pricing / scam',
    'Duplicate listing',
    'Wrong category or details',
    'Other',
  ];
}
