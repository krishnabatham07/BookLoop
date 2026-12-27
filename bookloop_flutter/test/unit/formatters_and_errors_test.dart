import 'package:bookloop_client/bookloop_client.dart';
import 'package:bookloop_flutter/core/errors/app_exception.dart';
import 'package:bookloop_flutter/core/utils/formatters.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppFormatters', () {
    test('formats INR currency properly', () {
      expect(AppFormatters.formatInr(450), contains('450'));
      expect(AppFormatters.formatInr(450), startsWith('₹'));
      expect(AppFormatters.formatInr(null), '—');
    });

    test('validates ISBN-10, ISBN-13, and empty strings', () {
      expect(AppFormatters.isValidIsbn(''), isTrue);
      expect(AppFormatters.isValidIsbn('9780262046305'), isTrue);
      expect(AppFormatters.isValidIsbn('978-0-262-04630-5'), isTrue);
      expect(AppFormatters.isValidIsbn('0262033844'), isTrue);
      expect(AppFormatters.isValidIsbn('12345'), isFalse);
    });
  });

  group('formatErrorMessage', () {
    test('extracts message from BookLoopException', () {
      final err = BookLoopException(
        message: 'Listing already reserved.',
        code: 'already_reserved',
      );
      expect(formatErrorMessage(err), 'Listing already reserved.');
    });

    test('maps HTTP 401 and 403 ServerpodClientException cleanly', () {
      expect(
        formatErrorMessage(ServerpodClientException('Unauthorized', 401)),
        'Please sign in to continue.',
      );
      expect(
        formatErrorMessage(ServerpodClientException('Forbidden', 403)),
        'You do not have permission to perform this action.',
      );
    });
  });
}
