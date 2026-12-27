import '../generated/protocol.dart';

abstract final class Validators {
  static const Set<String> allowedCategories = {
    'Engineering',
    'Computer Science',
    'Medical',
    'Commerce',
    'Science',
    'Arts',
    'Competitive Exams',
    'School Books',
    'Other Academic Books',
  };

  static const Set<String> allowedConditions = {
    'like_new',
    'good',
    'fair',
    'heavily_used',
  };

  static const Set<String> allowedTransactionTypes = {
    'sell',
    'rent',
    'exchange',
    'sell_or_exchange',
  };

  static const Set<String> allowedListingStatuses = {
    'available',
    'reserved',
    'sold',
    'rented',
    'exchanged',
    'removed',
  };

  static const int maxPageSize = 50;
  static const int defaultPageSize = 20;

  static int clampPage(int? page) => (page == null || page < 1) ? 1 : page;

  static int clampPageSize(int? pageSize) {
    if (pageSize == null || pageSize < 1) return defaultPageSize;
    if (pageSize > maxPageSize) return maxPageSize;
    return pageSize;
  }

  static String requireNonEmpty(
    String value,
    String fieldName, {
    int maxLength = 200,
  }) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw BookLoopException(
        message: '$fieldName is required.',
        code: 'validation_error',
      );
    }
    if (trimmed.length > maxLength) {
      throw BookLoopException(
        message: '$fieldName must be at most $maxLength characters.',
        code: 'validation_error',
      );
    }
    return trimmed;
  }

  static String? optionalTrimmed(String? value, {int maxLength = 500}) {
    if (value == null) return null;
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.length > maxLength) {
      throw BookLoopException(
        message: 'Field exceeds maximum length of $maxLength characters.',
        code: 'validation_error',
      );
    }
    return trimmed;
  }

  static String? validateIsbn(String? isbn) {
    final trimmed = optionalTrimmed(isbn, maxLength: 24);
    if (trimmed == null) return null;
    final digits = trimmed.replaceAll(RegExp(r'[^0-9Xx]'), '');
    if (digits.length != 10 && digits.length != 13) {
      throw BookLoopException(
        message: 'ISBN must be 10 or 13 digits.',
        code: 'invalid_isbn',
      );
    }
    return trimmed;
  }

  static void validatePrice(
    double? value,
    String fieldName, {
    bool required = false,
  }) {
    if (value == null) {
      if (required) {
        throw BookLoopException(
          message: '$fieldName is required.',
          code: 'validation_error',
        );
      }
      return;
    }
    if (value.isNaN || value.isInfinite || value < 0 || value > 100000) {
      throw BookLoopException(
        message: '$fieldName must be between ₹0 and ₹1,00,000.',
        code: 'invalid_price',
      );
    }
  }

  static void validateListingInput(ListingInput input) {
    requireNonEmpty(input.title, 'Book title', maxLength: 180);
    requireNonEmpty(input.author, 'Author', maxLength: 120);
    requireNonEmpty(input.description, 'Description', maxLength: 2500);
    validateIsbn(input.isbn);

    if (!allowedCategories.contains(input.category)) {
      throw BookLoopException(
        message: 'Invalid category: ${input.category}.',
        code: 'invalid_category',
      );
    }
    if (!allowedConditions.contains(input.condition)) {
      throw BookLoopException(
        message: 'Invalid book condition: ${input.condition}.',
        code: 'invalid_condition',
      );
    }
    if (!allowedTransactionTypes.contains(input.transactionType)) {
      throw BookLoopException(
        message: 'Invalid transaction type: ${input.transactionType}.',
        code: 'invalid_transaction_type',
      );
    }

    validatePrice(input.originalPrice, 'Original price');

    if (input.transactionType == 'sell' ||
        input.transactionType == 'sell_or_exchange') {
      validatePrice(input.askingPrice, 'Asking price', required: true);
      if ((input.askingPrice ?? 0) <= 0) {
        throw BookLoopException(
          message: 'Asking price must be greater than ₹0.',
          code: 'invalid_price',
        );
      }
    }

    if (input.transactionType == 'rent') {
      validatePrice(input.rentalRate, 'Rental rate', required: true);
      if ((input.rentalRate ?? 0) <= 0) {
        throw BookLoopException(
          message: 'Rental rate must be greater than ₹0.',
          code: 'invalid_price',
        );
      }
      validatePrice(input.securityDeposit, 'Security deposit');
      if (input.rentalDurationDays == null ||
          input.rentalDurationDays! < 1 ||
          input.rentalDurationDays! > 365) {
        throw BookLoopException(
          message: 'Rental duration must be between 1 and 365 days.',
          code: 'invalid_rental_duration',
        );
      }
    }

    if (input.transactionType == 'exchange' ||
        input.transactionType == 'sell_or_exchange') {
      validatePrice(input.exchangeCashAdjustment, 'Cash adjustment');
    }

    if (input.semester != null && (input.semester! < 1 || input.semester! > 12)) {
      throw BookLoopException(
        message: 'Semester must be between 1 and 12.',
        code: 'invalid_semester',
      );
    }

    if (input.imageUrls.length > 8) {
      throw BookLoopException(
        message: 'You can attach up to 8 photographs per listing.',
        code: 'too_many_images',
      );
    }
  }

  static bool matchesCollegeEmailDomain(String email, String? emailDomain) {
    if (emailDomain == null || emailDomain.trim().isEmpty) return false;
    final normalizedEmail = email.trim().toLowerCase();
    final parts = normalizedEmail.split('@');
    if (parts.length != 2) return false;
    final domain = parts[1];
    final target = emailDomain.trim().toLowerCase().replaceFirst('@', '');
    return domain == target || domain.endsWith('.$target');
  }
}
