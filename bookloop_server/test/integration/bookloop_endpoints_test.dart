import 'package:bookloop_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('BookLoop full-stack integration suite', (
    sessionBuilder,
    endpoints,
  ) {
    TestSessionBuilder asUser(String id) => sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            id,
            const {},
          ),
        );

    Future<(int collegeId, UserProfile seller, UserProfile buyer, UserProfile outsider)>
    seedActors() async {
      final colleges = await endpoints.college.getColleges(sessionBuilder);
      expect(colleges, isNotEmpty);
      final college = colleges.first;

      final seller = await endpoints.auth.completeOnboarding(
        asUser('seller-uid-1'),
        name: 'Aarav Seller',
        email: 'aarav@${college.emailDomain ?? "nitt.edu"}',
        collegeId: college.id!,
        branch: 'Computer Science & Engineering',
        academicYear: '3rd Year',
      );
      final buyer = await endpoints.auth.completeOnboarding(
        asUser('buyer-uid-2'),
        name: 'Diya Buyer',
        email: 'diya@gmail.com',
        collegeId: college.id!,
        branch: 'Computer Science & Engineering',
        academicYear: '2nd Year',
      );
      final outsider = await endpoints.auth.completeOnboarding(
        asUser('outsider-uid-3'),
        name: 'Rohan Outsider',
        email: 'rohan@gmail.com',
        collegeId: college.id!,
        branch: 'Mechanical Engineering',
        academicYear: '4th Year',
      );
      return (college.id!, seller, buyer, outsider);
    }

    test('blocks unauthorized access to protected endpoints', () async {
      expect(
        () => endpoints.profile.getProfile(sessionBuilder),
        throwsA(isA<BookLoopException>()),
      );
      expect(
        () => endpoints.chat.getConversations(sessionBuilder),
        throwsA(isA<BookLoopException>()),
      );
      expect(
        () => endpoints.admin.getPlatformStats(sessionBuilder),
        throwsA(isA<BookLoopException>()),
      );
    });

    test('auto-verifies college email domain and queues non-domain emails', () async {
      final (_, seller, buyer, _) = await seedActors();
      expect(seller.verificationStatus, 'verified');
      expect(buyer.verificationStatus, 'pending');
    });

    test('listing creation, search, filters, favourites & ownership enforcement', () async {
      final (collegeId, seller, buyer, _) = await seedActors();
      final sellerSession = asUser('seller-uid-1');
      final buyerSession = asUser('buyer-uid-2');

      final created = await endpoints.listing.createListing(
        sellerSession,
        ListingInput(
          title: 'Operating System Concepts',
          author: 'Abraham Silberschatz',
          isbn: '9781119800361',
          edition: '10th Edition',
          category: 'Computer Science',
          subject: 'Operating Systems',
          description: 'Hardcover textbook in great shape.',
          transactionType: 'sell',
          condition: 'like_new',
          originalPrice: 1100,
          askingPrice: 480,
          isNegotiable: true,
          collegeId: collegeId,
          branch: 'Computer Science & Engineering',
          semester: 5,
          imageUrls: const [],
          storagePaths: const [],
        ),
      );
      expect(created.listing.sellerId, seller.id);
      expect(created.listing.status, 'available');

      // Search & server-side filters
      final searchRes = await endpoints.search.searchBooks(
        buyerSession,
        query: 'Silberschatz',
        collegeId: collegeId,
        category: 'Computer Science',
        condition: 'like_new',
        minPrice: 200,
        maxPrice: 600,
      );
      expect(searchRes.totalCount, 1);
      expect(searchRes.items.first.listing.id, created.listing.id);

      // Non-owner cannot delete seller's listing
      expect(
        () => endpoints.listing.deleteListing(buyerSession, created.listing.id!),
        throwsA(isA<BookLoopException>()),
      );

      // Favourite operations
      await endpoints.favourite.addFavourite(buyerSession, created.listing.id!);
      final favs = await endpoints.favourite.getMyFavourites(buyerSession);
      expect(favs.items.any((i) => i.listing.id == created.listing.id), isTrue);
      await endpoints.favourite.removeFavourite(buyerSession, created.listing.id!);
      final isFav = await endpoints.favourite.isFavourite(
        buyerSession,
        created.listing.id!,
      );
      expect(isFav, isFalse);
      expect(buyer.id, isNotNull);
    });

    test('chat restricts access strictly to buyer and seller', () async {
      final (collegeId, _, _, _) = await seedActors();
      final sellerSession = asUser('seller-uid-1');
      final buyerSession = asUser('buyer-uid-2');
      final outsiderSession = asUser('outsider-uid-3');

      final listing = await endpoints.listing.createListing(
        sellerSession,
        ListingInput(
          title: 'Computer Networking',
          author: 'Kurose & Ross',
          category: 'Computer Science',
          description: 'Top-down approach, clean pages.',
          transactionType: 'sell',
          condition: 'good',
          askingPrice: 400,
          isNegotiable: true,
          collegeId: collegeId,
          imageUrls: const [],
          storagePaths: const [],
        ),
      );

      final conv = await endpoints.chat.createConversation(
        buyerSession,
        listing.listing.id!,
      );
      await endpoints.chat.sendMessage(
        buyerSession,
        conversationId: conv.id!,
        messageText: 'Is this still available near the library?',
      );

      final messages = await endpoints.chat.getMessages(sellerSession, conv.id!);
      expect(messages.length, 1);

      // Outsider is forbidden from reading or sending in this conversation
      expect(
        () => endpoints.chat.getMessages(outsiderSession, conv.id!),
        throwsA(isA<BookLoopException>()),
      );
      expect(
        () => endpoints.chat.sendMessage(
          outsiderSession,
          conversationId: conv.id!,
          messageText: 'Intruder message',
        ),
        throwsA(isA<BookLoopException>()),
      );
    });

    test('offer acceptance, buy lifecycle, double-reservation prevention & reviews', () async {
      final (collegeId, _, _, _) = await seedActors();
      final sellerSession = asUser('seller-uid-1');
      final buyerSession = asUser('buyer-uid-2');
      final outsiderSession = asUser('outsider-uid-3');

      final listing = await endpoints.listing.createListing(
        sellerSession,
        ListingInput(
          title: 'Database System Concepts',
          author: 'Korth',
          category: 'Computer Science',
          description: '7th edition, clean pages.',
          transactionType: 'sell',
          condition: 'good',
          askingPrice: 500,
          isNegotiable: true,
          collegeId: collegeId,
          imageUrls: const [],
          storagePaths: const [],
        ),
      );

      final offer = await endpoints.offer.createOffer(
        buyerSession,
        listingId: listing.listing.id!,
        offerType: 'buy',
        proposedPrice: 450,
      );
      final accepted = await endpoints.offer.respondToOffer(
        sellerSession,
        offerId: offer.id!,
        action: 'accept',
      );
      expect(accepted.status, 'accepted');

      // Second buyer cannot reserve an already reserved book!
      expect(
        () => endpoints.transaction.createTransaction(
          outsiderSession,
          listingId: listing.listing.id!,
          transactionType: 'buy',
        ),
        throwsA(isA<BookLoopException>()),
      );

      final txs = await endpoints.transaction.getMyTransactions(buyerSession);
      expect(txs.length, 1);
      final txId = txs.first.transaction.id!;

      // Review before completion must fail
      expect(
        () => endpoints.review.createReview(
          buyerSession,
          transactionId: txId,
          rating: 5,
        ),
        throwsA(isA<BookLoopException>()),
      );

      // Mutual handover completes sale
      final afterBuyer = await endpoints.transaction.confirmHandover(
        buyerSession,
        transactionId: txId,
      );
      expect(afterBuyer.transaction.status, 'reserved');
      final afterSeller = await endpoints.transaction.confirmHandover(
        sellerSession,
        transactionId: txId,
      );
      expect(afterSeller.transaction.status, 'sold');

      // Outsider cannot review someone else's transaction
      expect(
        () => endpoints.review.createReview(
          outsiderSession,
          transactionId: txId,
          rating: 1,
        ),
        throwsA(isA<BookLoopException>()),
      );

      // Buyer can review once, duplicate blocked
      final review = await endpoints.review.createReview(
        buyerSession,
        transactionId: txId,
        rating: 5,
        comment: 'Smooth campus meetup!',
      );
      expect(review.rating, 5);
      expect(
        () => endpoints.review.createReview(
          buyerSession,
          transactionId: txId,
          rating: 4,
        ),
        throwsA(isA<BookLoopException>()),
      );
    });

    test('rental lifecycle transitions Available -> Reserved -> Rented -> Returned', () async {
      final (collegeId, _, _, _) = await seedActors();
      final sellerSession = asUser('seller-uid-1');
      final buyerSession = asUser('buyer-uid-2');

      final listing = await endpoints.listing.createListing(
        sellerSession,
        ListingInput(
          title: 'Engineering Mechanics',
          author: 'Timoshenko',
          category: 'Engineering',
          description: 'Available for semester rent.',
          transactionType: 'rent',
          condition: 'good',
          rentalRate: 150,
          rentalDurationDays: 30,
          securityDeposit: 300,
          isNegotiable: false,
          collegeId: collegeId,
          imageUrls: const [],
          storagePaths: const [],
        ),
      );

      final req = await endpoints.rental.requestRental(
        buyerSession,
        listingId: listing.listing.id!,
        rentalDays: 30,
      );
      expect(req.transaction.status, 'reserved');
      expect(req.rentalRecord?.status, 'reserved');

      await endpoints.rental.confirmRental(
        buyerSession,
        transactionId: req.transaction.id!,
      );
      final rented = await endpoints.rental.confirmRental(
        sellerSession,
        transactionId: req.transaction.id!,
      );
      expect(rented.transaction.status, 'rented');
      expect(rented.rentalRecord?.status, 'rented');

      await endpoints.rental.confirmReturn(buyerSession, req.transaction.id!);
      final returned = await endpoints.rental.confirmReturn(
        sellerSession,
        req.transaction.id!,
      );
      expect(returned.status, 'returned');

      // Listing re-opens as available after return completes
      final refreshed = await endpoints.listing.getListingById(
        buyerSession,
        listing.listing.id!,
      );
      expect(refreshed.listing.status, 'available');
    });

    test('rejects invalid image upload folders, file types & non-admin calls', () async {
      await seedActors();
      final buyerSession = asUser('buyer-uid-2');

      expect(
        () => endpoints.upload.getUploadDescription(
          buyerSession,
          folder: 'system_secrets',
          fileExtension: 'jpg',
        ),
        throwsA(isA<BookLoopException>()),
      );
      expect(
        () => endpoints.upload.getUploadDescription(
          buyerSession,
          folder: 'listings',
          fileExtension: 'exe',
        ),
        throwsA(isA<BookLoopException>()),
      );
      expect(
        () => endpoints.admin.getPlatformStats(buyerSession),
        throwsA(isA<BookLoopException>()),
      );
    });
  });
}
