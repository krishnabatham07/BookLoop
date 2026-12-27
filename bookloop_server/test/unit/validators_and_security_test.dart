import 'package:bookloop_server/src/business/auth_guard.dart';
import 'package:bookloop_server/src/generated/protocol.dart';
import 'package:bookloop_server/src/utils/validators.dart';
import 'package:test/test.dart';

void main() {
  ListingInput validSellInput() => ListingInput(
        title: 'Introduction to Algorithms',
        author: 'Thomas H. Cormen',
        isbn: '9780262046305',
        edition: '4th Edition',
        category: 'Computer Science',
        subject: 'Algorithms',
        description: 'Clean copy with minimal pencil annotations.',
        transactionType: 'sell',
        condition: 'good',
        originalPrice: 1200,
        askingPrice: 550,
        isNegotiable: true,
        collegeId: 1,
        branch: 'Computer Science & Engineering',
        semester: 4,
        imageUrls: const ['https://example.com/book.jpg'],
        storagePaths: const ['uploads/listings/1/book.jpg'],
      );

  group('Validators.validateListingInput', () {
    test('accepts valid sell listing', () {
      expect(() => Validators.validateListingInput(validSellInput()), returnsNormally);
    });

    test('rejects sell listing with missing or zero askingPrice', () {
      final invalid = validSellInput().copyWith(askingPrice: 0);
      expect(
        () => Validators.validateListingInput(invalid),
        throwsA(isA<BookLoopException>()),
      );
    });

    test('accepts valid rent listing and rejects missing duration', () {
      final validRent = validSellInput().copyWith(
        transactionType: 'rent',
        askingPrice: null,
        rentalRate: 120,
        rentalDurationDays: 30,
        securityDeposit: 300,
      );
      expect(() => Validators.validateListingInput(validRent), returnsNormally);

      final invalidRent = validRent.copyWith(rentalDurationDays: 0);
      expect(
        () => Validators.validateListingInput(invalidRent),
        throwsA(isA<BookLoopException>()),
      );
    });

    test('rejects invalid ISBN length', () {
      final badIsbn = validSellInput().copyWith(isbn: '12345');
      expect(
        () => Validators.validateListingInput(badIsbn),
        throwsA(isA<BookLoopException>()),
      );
    });

    test('rejects invalid category and condition', () {
      expect(
        () => Validators.validateListingInput(
          validSellInput().copyWith(category: 'Comics'),
        ),
        throwsA(isA<BookLoopException>()),
      );
      expect(
        () => Validators.validateListingInput(
          validSellInput().copyWith(condition: 'brand_new_invalid'),
        ),
        throwsA(isA<BookLoopException>()),
      );
    });

    test('rejects more than 8 listing images', () {
      final tooMany = validSellInput().copyWith(
        imageUrls: List.generate(9, (i) => 'https://example.com/$i.jpg'),
      );
      expect(
        () => Validators.validateListingInput(tooMany),
        throwsA(isA<BookLoopException>()),
      );
    });
  });

  group('Validators.matchesCollegeEmailDomain', () {
    test('matches exact and subdomain institutional emails', () {
      expect(
        Validators.matchesCollegeEmailDomain('aarav@nitt.edu', 'nitt.edu'),
        isTrue,
      );
      expect(
        Validators.matchesCollegeEmailDomain(
          'priya@cs.nitt.edu',
          '@nitt.edu',
        ),
        isTrue,
      );
      expect(
        Validators.matchesCollegeEmailDomain('aarav@gmail.com', 'nitt.edu'),
        isFalse,
      );
      expect(
        Validators.matchesCollegeEmailDomain('aarav@nitt.edu', null),
        isFalse,
      );
    });
  });

  group('AuthGuard ownership & participation enforcement', () {
    UserProfile makeUser(int id, {String role = 'student'}) => UserProfile(
          id: id,
          authUserId: 'auth-$id',
          name: 'Student $id',
          email: 'student$id@nitt.edu',
          role: role,
          verificationStatus: 'verified',
          isSuspended: false,
          notificationsEnabled: true,
          createdAt: DateTime.now().toUtc(),
          updatedAt: DateTime.now().toUtc(),
        );

    test('requireOwner permits owner and admin, blocks other students', () {
      final owner = makeUser(1);
      final intruder = makeUser(2);
      final admin = makeUser(3, role: 'admin');

      expect(() => AuthGuard.requireOwner(ownerId: 1, actor: owner), returnsNormally);
      expect(() => AuthGuard.requireOwner(ownerId: 1, actor: admin), returnsNormally);
      expect(
        () => AuthGuard.requireOwner(ownerId: 1, actor: intruder),
        throwsA(
          isA<BookLoopException>().having((e) => e.code, 'code', 'forbidden'),
        ),
      );
    });

    test('requireParticipant permits only buyer and seller', () {
      final buyer = makeUser(10);
      final seller = makeUser(20);
      final outsider = makeUser(30);

      expect(
        () => AuthGuard.requireParticipant(buyerId: 10, sellerId: 20, actor: buyer),
        returnsNormally,
      );
      expect(
        () => AuthGuard.requireParticipant(buyerId: 10, sellerId: 20, actor: seller),
        returnsNormally,
      );
      expect(
        () => AuthGuard.requireParticipant(
          buyerId: 10,
          sellerId: 20,
          actor: outsider,
        ),
        throwsA(
          isA<BookLoopException>().having((e) => e.code, 'code', 'forbidden'),
        ),
      );
    });
  });
}
