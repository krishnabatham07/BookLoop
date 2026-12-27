import 'package:bookloop_flutter/core/theme/app_theme.dart';
import 'package:bookloop_flutter/core/widgets/book_listing_card.dart';
import 'package:bookloop_flutter/core/widgets/book_search_bar.dart';
import 'package:bookloop_flutter/core/widgets/empty_state_widget.dart';
import 'package:bookloop_flutter/core/widgets/verification_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(body: child),
      );

  testWidgets('BookListingCard renders price, discount, condition, and triggers favourite', (
    tester,
  ) async {
    var tapped = false;
    var favToggled = false;

    await tester.pumpWidget(
      wrap(
        SizedBox(
          width: 200,
          height: 310,
          child: BookListingCard(
            title: 'Introduction to Algorithms',
            author: 'Thomas H. Cormen',
            transactionType: 'sell',
            condition: 'like_new',
            askingPrice: 500,
            originalPrice: 1000,
            collegeName: 'NIT Trichy',
            createdAt: DateTime.now(),
            isFavourite: false,
            onTap: () => tapped = true,
            onToggleFavourite: () => favToggled = true,
          ),
        ),
      ),
    );

    expect(find.text('Introduction to Algorithms'), findsAtLeastNWidgets(1));
    expect(find.text('Thomas H. Cormen'), findsOneWidget);
    expect(find.text('50% off'), findsOneWidget);
    expect(find.text('Like New'), findsOneWidget);
    expect(find.text('NIT Trichy'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_border_rounded));
    expect(favToggled, isTrue);

    await tester.tap(find.text('Introduction to Algorithms').last);
    expect(tapped, isTrue);
  });

  testWidgets('BookSearchBar supports text entry and scan button callback', (
    tester,
  ) async {
    var scanned = false;
    final ctrl = TextEditingController();

    await tester.pumpWidget(
      wrap(
        BookSearchBar(
          controller: ctrl,
          onScanIsbn: () => scanned = true,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'CLRS');
    expect(ctrl.text, 'CLRS');

    await tester.tap(find.byIcon(Icons.qr_code_scanner_rounded));
    expect(scanned, isTrue);
  });

  testWidgets('VerificationBadge and EmptyStateWidget display expected labels', (
    tester,
  ) async {
    var actionCalled = false;

    await tester.pumpWidget(
      wrap(
        Column(
          children: [
            const VerificationBadge(status: 'verified'),
            const VerificationBadge(status: 'pending'),
            Expanded(
              child: EmptyStateWidget(
                icon: Icons.book_outlined,
                title: 'No Books Found',
                message: 'Try another filter',
                actionLabel: 'Reset',
                onAction: () => actionCalled = true,
              ),
            ),
          ],
        ),
      ),
    );

    expect(find.text('Verified Student'), findsOneWidget);
    expect(find.text('Verification Pending'), findsOneWidget);
    expect(find.text('No Books Found'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    expect(actionCalled, isTrue);
  });
}
