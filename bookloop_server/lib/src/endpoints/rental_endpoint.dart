import 'package:serverpod/serverpod.dart';

import '../business/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/notification_service.dart';
import 'transaction_endpoint.dart';

class RentalEndpoint extends Endpoint {
  /// Requests a rental reservation on an available rent listing atomically.
  Future<TransactionDetail> requestRental(
    Session session, {
    required int listingId,
    int? rentalDays,
    String? meetupLocation,
  }) {
    return TransactionEndpoint().createTransaction(
      session,
      listingId: listingId,
      transactionType: 'rent',
      rentalDays: rentalDays,
      meetupLocation: meetupLocation,
    );
  }

  /// Confirms rental handover (Available -> Reserved -> Rented).
  Future<TransactionDetail> confirmRental(
    Session session, {
    required int transactionId,
    String? meetupLocation,
  }) {
    return TransactionEndpoint().confirmHandover(
      session,
      transactionId: transactionId,
      meetupLocation: meetupLocation,
    );
  }

  /// Mutual return confirmation for an active rental (Rented -> Returned).
  /// Once both borrower and lender confirm return, the rental closes,
  /// deposit settlement is marked complete, and the listing becomes available again.
  Future<RentalRecord> confirmReturn(
    Session session,
    int transactionId,
  ) async {
    final actor = await AuthGuard.requireProfile(session);
    final now = DateTime.now().toUtc();

    final updatedRecord = await session.db.transaction((transaction) async {
      final tx = await BookTransaction.db.findById(
        session,
        transactionId,
        transaction: transaction,
      );
      if (tx == null || tx.transactionType != 'rent') {
        throw BookLoopException(
          message: 'Rental transaction not found.',
          code: 'not_found',
        );
      }
      AuthGuard.requireParticipant(
        buyerId: tx.buyerId,
        sellerId: tx.sellerId,
        actor: actor,
      );

      if (tx.status != 'rented') {
        throw BookLoopException(
          message: 'Return can only be confirmed while the book is rented.',
          code: 'invalid_state',
        );
      }

      final record = await RentalRecord.db.findFirstRow(
        session,
        where: (t) => t.transactionId.equals(transactionId),
        transaction: transaction,
      );
      if (record == null) {
        throw BookLoopException(
          message: 'Rental record not found.',
          code: 'not_found',
        );
      }

      final buyerReturned = record.buyerConfirmedReturn || actor.id == tx.buyerId;
      final sellerReturned =
          record.sellerConfirmedReturn || actor.id == tx.sellerId;
      final bothReturned = buyerReturned && sellerReturned;

      final savedRecord = await RentalRecord.db.updateRow(
        session,
        record.copyWith(
          buyerConfirmedReturn: buyerReturned,
          sellerConfirmedReturn: sellerReturned,
          actualReturnDate: bothReturned ? now : record.actualReturnDate,
          status: bothReturned ? 'returned' : record.status,
        ),
        transaction: transaction,
      );

      if (bothReturned) {
        await BookTransaction.db.updateRow(
          session,
          tx.copyWith(status: 'returned', completedAt: now),
          transaction: transaction,
        );

        final listing = await Listing.db.findById(
          session,
          tx.listingId,
          transaction: transaction,
        );
        if (listing != null) {
          await Listing.db.updateRow(
            session,
            listing.copyWith(status: 'available', updatedAt: now),
            transaction: transaction,
          );
        }
      }

      return savedRecord;
    });

    final tx = await BookTransaction.db.findById(session, transactionId);
    if (tx != null) {
      final otherId = tx.buyerId == actor.id ? tx.sellerId : tx.buyerId;
      await NotificationService.notifyUser(
        session,
        userId: otherId,
        title: updatedRecord.status == 'returned'
            ? 'Book Return Completed'
            : 'Return Confirmation Requested',
        body: updatedRecord.status == 'returned'
            ? 'Both parties confirmed the rental return. Deposit settlement completed.'
            : '${actor.name} confirmed returning the rented book. Please confirm receipt.',
        type: 'rental_reminder',
        referenceId: transactionId,
      );
    }

    return updatedRecord;
  }

  /// Returns all rental records associated with the authenticated user.
  Future<List<RentalRecord>> getRentalRecords(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    final txs = await BookTransaction.db.find(
      session,
      where: (t) =>
          t.transactionType.equals('rent') &
          (t.buyerId.equals(user.id!) | t.sellerId.equals(user.id!)),
    );
    if (txs.isEmpty) return [];
    final txIds = txs.map((t) => t.id!).toSet();
    return RentalRecord.db.find(
      session,
      where: (t) => t.transactionId.inSet(txIds),
      orderBy: (t) => t.startDate,
      orderDescending: true,
    );
  }
}
