import 'package:serverpod/serverpod.dart';

import '../business/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/notification_service.dart';
import '../utils/validators.dart';

class TransactionEndpoint extends Endpoint {
  /// Atomically reserves an available listing for buy, rent, or exchange.
  /// Uses PostgreSQL `SELECT ... FOR UPDATE` row locking so two buyers can never
  /// reserve the same book concurrently.
  Future<TransactionDetail> createTransaction(
    Session session, {
    required int listingId,
    required String transactionType,
    double? agreedPrice,
    String? exchangeNotes,
    String? meetupLocation,
    int? rentalDays,
  }) async {
    final buyer = await AuthGuard.requireProfile(session);
    const allowed = {'buy', 'rent', 'exchange'};
    if (!allowed.contains(transactionType)) {
      throw BookLoopException(
        message: 'Invalid transaction type: $transactionType.',
        code: 'invalid_transaction_type',
      );
    }

    final now = DateTime.now().toUtc();

    final created = await session.db.transaction((transaction) async {
      await session.db.unsafeQuery(
        'SELECT id FROM listing WHERE id = @listingId FOR UPDATE',
        transaction: transaction,
        parameters: QueryParameters.named({'listingId': listingId}),
      );

      final listing = await Listing.db.findById(
        session,
        listingId,
        transaction: transaction,
      );
      if (listing == null || listing.status != 'available') {
        throw BookLoopException(
          message: 'This book is no longer available.',
          code: 'already_reserved',
        );
      }
      if (listing.sellerId == buyer.id) {
        throw BookLoopException(
          message: 'You cannot initiate a transaction on your own listing.',
          code: 'self_transaction',
        );
      }

      final compatible = switch (listing.transactionType) {
        'sell' => transactionType == 'buy',
        'rent' => transactionType == 'rent',
        'exchange' => transactionType == 'exchange',
        'sell_or_exchange' =>
          transactionType == 'buy' || transactionType == 'exchange',
        _ => false,
      };
      if (!compatible) {
        throw BookLoopException(
          message: 'This listing does not support $transactionType.',
          code: 'incompatible_transaction_type',
        );
      }

      if (transactionType == 'exchange') {
        Validators.requireNonEmpty(
          exchangeNotes ?? '',
          'Exchange book proposal',
          maxLength: 500,
        );
      }

      final finalPrice =
          agreedPrice ??
          (transactionType == 'rent' ? listing.rentalRate : listing.askingPrice);
      Validators.validatePrice(finalPrice, 'Agreed price');

      final initialTxStatus =
          transactionType == 'exchange' ? 'exchange_requested' : 'reserved';

      // Reserve listing immediately for buy/rent; for exchange, mark reserved once requested.
      await Listing.db.updateRow(
        session,
        listing.copyWith(status: 'reserved', updatedAt: now),
        transaction: transaction,
      );

      final tx = await BookTransaction.db.insertRow(
        session,
        BookTransaction(
          listingId: listingId,
          buyerId: buyer.id!,
          sellerId: listing.sellerId,
          offerId: null,
          transactionType: transactionType,
          status: initialTxStatus,
          agreedPrice: finalPrice,
          exchangeNotes: Validators.optionalTrimmed(
            exchangeNotes,
            maxLength: 500,
          ),
          meetupLocation: Validators.optionalTrimmed(
            meetupLocation,
            maxLength: 200,
          ),
          buyerConfirmedHandover: false,
          sellerConfirmedHandover: false,
          createdAt: now,
          completedAt: null,
        ),
        transaction: transaction,
      );

      if (transactionType == 'rent') {
        final days = (rentalDays ?? listing.rentalDurationDays ?? 30).clamp(
          1,
          365,
        );
        await RentalRecord.db.insertRow(
          session,
          RentalRecord(
            transactionId: tx.id!,
            startDate: now,
            expectedReturnDate: now.add(Duration(days: days)),
            actualReturnDate: null,
            depositAmount: listing.securityDeposit ?? 0,
            rentalRate: finalPrice ?? listing.rentalRate ?? 0,
            buyerConfirmedReturn: false,
            sellerConfirmedReturn: false,
            status: 'reserved',
          ),
          transaction: transaction,
        );
      }

      return tx;
    });

    await NotificationService.notifyUser(
      session,
      userId: created.sellerId,
      title: 'New ${transactionType.toUpperCase()} Request',
      body: '${buyer.name} reserved your book for $transactionType.',
      type: 'transaction',
      referenceId: created.id,
    );

    return (await _hydrateTransactions(session, [created], buyer.id!)).first;
  }

  /// Updates transaction status along valid state-machine transitions
  /// (e.g. exchange_requested -> negotiating -> accepted, or cancelling).
  Future<TransactionDetail> updateTransactionStatus(
    Session session, {
    required int transactionId,
    required String newStatus,
    String? meetupLocation,
  }) async {
    final actor = await AuthGuard.requireProfile(session);
    final now = DateTime.now().toUtc();

    final updated = await session.db.transaction((transaction) async {
      final tx = await BookTransaction.db.findById(
        session,
        transactionId,
        transaction: transaction,
      );
      if (tx == null) {
        throw BookLoopException(
          message: 'Transaction not found.',
          code: 'not_found',
        );
      }
      AuthGuard.requireParticipant(
        buyerId: tx.buyerId,
        sellerId: tx.sellerId,
        actor: actor,
      );

      _validateTransition(tx, newStatus, actor.id!);

      final listing = await Listing.db.findById(
        session,
        tx.listingId,
        transaction: transaction,
      );

      // Re-open listing if transaction is cancelled before handover completes.
      if (newStatus == 'cancelled' && listing != null) {
        await Listing.db.updateRow(
          session,
          listing.copyWith(status: 'available', updatedAt: now),
          transaction: transaction,
        );
        final rental = await RentalRecord.db.findFirstRow(
          session,
          where: (t) => t.transactionId.equals(tx.id!),
          transaction: transaction,
        );
        if (rental != null) {
          await RentalRecord.db.updateRow(
            session,
            rental.copyWith(status: 'cancelled'),
            transaction: transaction,
          );
        }
      }

      return BookTransaction.db.updateRow(
        session,
        tx.copyWith(
          status: newStatus,
          meetupLocation:
              Validators.optionalTrimmed(meetupLocation, maxLength: 200) ??
              tx.meetupLocation,
          completedAt:
              (newStatus == 'sold' ||
                  newStatus == 'completed' ||
                  newStatus == 'returned')
              ? now
              : tx.completedAt,
        ),
        transaction: transaction,
      );
    });

    final otherId = updated.buyerId == actor.id
        ? updated.sellerId
        : updated.buyerId;
    await NotificationService.notifyUser(
      session,
      userId: otherId,
      title: 'Transaction Updated',
      body: 'Status changed to ${updated.status.replaceAll('_', ' ')}.',
      type: 'transaction',
      referenceId: updated.id,
    );

    return (await _hydrateTransactions(session, [updated], actor.id!)).first;
  }

  /// Mutual handover confirmation. Both buyer and seller confirm campus handover:
  /// - Buy: transitions to `sold` & listing `sold`.
  /// - Rent: transitions to `rented`, starts rental clock & listing `rented`.
  /// - Exchange: transitions to `completed` & listing `exchanged`.
  Future<TransactionDetail> confirmHandover(
    Session session, {
    required int transactionId,
    String? meetupLocation,
  }) async {
    final actor = await AuthGuard.requireProfile(session);
    final now = DateTime.now().toUtc();

    final updated = await session.db.transaction((transaction) async {
      final tx = await BookTransaction.db.findById(
        session,
        transactionId,
        transaction: transaction,
      );
      if (tx == null) {
        throw BookLoopException(
          message: 'Transaction not found.',
          code: 'not_found',
        );
      }
      AuthGuard.requireParticipant(
        buyerId: tx.buyerId,
        sellerId: tx.sellerId,
        actor: actor,
      );

      final handoverAllowedStatuses = {'reserved', 'accepted'};
      if (!handoverAllowedStatuses.contains(tx.status)) {
        throw BookLoopException(
          message: 'Handover cannot be confirmed when status is ${tx.status}.',
          code: 'invalid_state',
        );
      }

      final buyerConfirmed = tx.buyerConfirmedHandover || actor.id == tx.buyerId;
      final sellerConfirmed =
          tx.sellerConfirmedHandover || actor.id == tx.sellerId;
      final bothConfirmed = buyerConfirmed && sellerConfirmed;

      var nextStatus = tx.status;
      DateTime? completedAt = tx.completedAt;

      if (bothConfirmed) {
        if (tx.transactionType == 'buy') {
          nextStatus = 'sold';
          completedAt = now;
        } else if (tx.transactionType == 'rent') {
          nextStatus = 'rented';
        } else if (tx.transactionType == 'exchange') {
          nextStatus = 'completed';
          completedAt = now;
        }

        final listing = await Listing.db.findById(
          session,
          tx.listingId,
          transaction: transaction,
        );
        if (listing != null) {
          final nextListingStatus = switch (tx.transactionType) {
            'buy' => 'sold',
            'rent' => 'rented',
            'exchange' => 'exchanged',
            _ => listing.status,
          };
          await Listing.db.updateRow(
            session,
            listing.copyWith(status: nextListingStatus, updatedAt: now),
            transaction: transaction,
          );
        }

        if (tx.transactionType == 'rent') {
          final rental = await RentalRecord.db.findFirstRow(
            session,
            where: (t) => t.transactionId.equals(tx.id!),
            transaction: transaction,
          );
          if (rental != null) {
            final duration = rental.expectedReturnDate.difference(
              rental.startDate,
            );
            await RentalRecord.db.updateRow(
              session,
              rental.copyWith(
                startDate: now,
                expectedReturnDate: now.add(
                  duration.inDays > 0 ? duration : const Duration(days: 30),
                ),
                status: 'rented',
              ),
              transaction: transaction,
            );
          }
        }
      }

      return BookTransaction.db.updateRow(
        session,
        tx.copyWith(
          buyerConfirmedHandover: buyerConfirmed,
          sellerConfirmedHandover: sellerConfirmed,
          meetupLocation:
              Validators.optionalTrimmed(meetupLocation, maxLength: 200) ??
              tx.meetupLocation,
          status: nextStatus,
          completedAt: completedAt,
        ),
        transaction: transaction,
      );
    });

    final otherId = updated.buyerId == actor.id
        ? updated.sellerId
        : updated.buyerId;
    await NotificationService.notifyUser(
      session,
      userId: otherId,
      title: updated.buyerConfirmedHandover && updated.sellerConfirmedHandover
          ? 'Handover Completed!'
          : 'Handover Confirmation Needed',
      body: updated.buyerConfirmedHandover && updated.sellerConfirmedHandover
          ? 'Both parties confirmed handover. Status is now ${updated.status}.'
          : '${actor.name} confirmed campus handover. Please confirm on your side.',
      type: 'transaction',
      referenceId: updated.id,
    );

    return (await _hydrateTransactions(session, [updated], actor.id!)).first;
  }

  /// Returns all transactions where the authenticated user is buyer or seller.
  Future<List<TransactionDetail>> getMyTransactions(
    Session session, {
    String? filter,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    final rows = await BookTransaction.db.find(
      session,
      where: (t) {
        Expression<dynamic> expr =
            t.buyerId.equals(user.id!) | t.sellerId.equals(user.id!);
        if (filter == 'buying') {
          expr = t.buyerId.equals(user.id!);
        } else if (filter == 'selling') {
          expr = t.sellerId.equals(user.id!);
        } else if (filter == 'rent') {
          expr = expr & t.transactionType.equals('rent');
        } else if (filter == 'exchange') {
          expr = expr & t.transactionType.equals('exchange');
        }
        return expr;
      },
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: 100,
    );
    return _hydrateTransactions(session, rows, user.id!);
  }

  /// Returns a single transaction detail for one of its participants.
  Future<TransactionDetail> getTransactionById(
    Session session,
    int transactionId,
  ) async {
    final user = await AuthGuard.requireProfile(session);
    final tx = await BookTransaction.db.findById(session, transactionId);
    if (tx == null) {
      throw BookLoopException(
        message: 'Transaction not found.',
        code: 'not_found',
      );
    }
    AuthGuard.requireParticipant(
      buyerId: tx.buyerId,
      sellerId: tx.sellerId,
      actor: user,
      allowAdmin: true,
    );
    return (await _hydrateTransactions(session, [tx], user.id!)).first;
  }

  void _validateTransition(BookTransaction tx, String next, int actorId) {
    if (next == 'cancelled') {
      const cancellable = {
        'reserved',
        'exchange_requested',
        'negotiating',
        'accepted',
      };
      if (!cancellable.contains(tx.status)) {
        throw BookLoopException(
          message: 'Cannot cancel a transaction in status ${tx.status}.',
          code: 'invalid_transition',
        );
      }
      return;
    }

    if (tx.transactionType == 'exchange') {
      final valid =
          (tx.status == 'exchange_requested' &&
              (next == 'negotiating' || next == 'accepted')) ||
          (tx.status == 'negotiating' && next == 'accepted');
      if (!valid) {
        throw BookLoopException(
          message: 'Invalid exchange transition: ${tx.status} -> $next.',
          code: 'invalid_transition',
        );
      }
      if (next == 'accepted' && actorId != tx.sellerId) {
        throw BookLoopException(
          message: 'Only the listing owner can accept an exchange proposal.',
          code: 'forbidden',
        );
      }
      return;
    }

    throw BookLoopException(
      message: 'Use confirmHandover or confirmReturn to advance ${tx.transactionType} transactions.',
      code: 'invalid_transition',
    );
  }

  Future<List<TransactionDetail>> _hydrateTransactions(
    Session session,
    List<BookTransaction> txs,
    int viewerId,
  ) async {
    if (txs.isEmpty) return [];

    final txIds = txs.map((t) => t.id!).toSet();
    final listingIds = txs.map((t) => t.listingId).toSet();
    final userIds = {
      ...txs.map((t) => t.buyerId),
      ...txs.map((t) => t.sellerId),
    };

    final listings = await Listing.db.find(
      session,
      where: (t) => t.id.inSet(listingIds),
    );
    final bookIds = listings.map((l) => l.bookId).toSet();

    final results = await Future.wait([
      Book.db.find(session, where: (t) => t.id.inSet(bookIds)),
      ListingImage.db.find(
        session,
        where: (t) => t.listingId.inSet(listingIds),
        orderBy: (t) => t.displayOrder,
      ),
      UserProfile.db.find(session, where: (t) => t.id.inSet(userIds)),
      RentalRecord.db.find(
        session,
        where: (t) => t.transactionId.inSet(txIds),
      ),
      Review.db.find(
        session,
        where: (t) =>
            t.transactionId.inSet(txIds) & t.reviewerId.equals(viewerId),
      ),
    ]);

    final listingMap = {for (final l in listings) l.id!: l};
    final bookMap = {for (final b in results[0] as List<Book>) b.id!: b};
    final firstImg = <int, String>{};
    for (final img in results[1] as List<ListingImage>) {
      firstImg.putIfAbsent(img.listingId, () => img.imageUrl);
    }
    final userMap = {for (final u in results[2] as List<UserProfile>) u.id!: u};
    final rentalMap = {
      for (final r in results[3] as List<RentalRecord>) r.transactionId: r,
    };
    final reviewedTxIds = {
      for (final r in results[4] as List<Review>) r.transactionId,
    };

    final details = <TransactionDetail>[];
    for (final tx in txs) {
      final listing = listingMap[tx.listingId];
      final book = listing != null ? bookMap[listing.bookId] : null;
      final buyer = userMap[tx.buyerId];
      final seller = userMap[tx.sellerId];
      if (listing == null || book == null || buyer == null || seller == null) {
        continue;
      }

      details.add(
        TransactionDetail(
          transaction: tx,
          listing: listing,
          book: book,
          listingImageUrl: firstImg[tx.listingId],
          buyer: buyer.copyWith(fcmToken: null),
          seller: seller.copyWith(fcmToken: null),
          rentalRecord: rentalMap[tx.id!],
          hasReviewed: reviewedTxIds.contains(tx.id),
        ),
      );
    }
    return details;
  }
}
