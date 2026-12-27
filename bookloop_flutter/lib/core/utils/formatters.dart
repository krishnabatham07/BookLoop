import 'package:intl/intl.dart';

abstract final class AppFormatters {
  static final NumberFormat _inr = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static String formatInr(double? amount) {
    if (amount == null) return '—';
    if (amount == amount.roundToDouble()) {
      return _inr.format(amount);
    }
    return '₹${amount.toStringAsFixed(2)}';
  }

  static String relativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final diff = now.difference(dateTime.toLocal());
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat('d MMM yyyy').format(dateTime.toLocal());
  }

  static String shortDate(DateTime dateTime) {
    return DateFormat('d MMM yyyy').format(dateTime.toLocal());
  }

  static String messageTime(DateTime dateTime) {
    return DateFormat('h:mm a').format(dateTime.toLocal());
  }

  static bool isValidIsbn(String raw) {
    final cleaned = raw.replaceAll(RegExp(r'[^0-9Xx]'), '');
    return cleaned.isEmpty || cleaned.length == 10 || cleaned.length == 13;
  }
}
