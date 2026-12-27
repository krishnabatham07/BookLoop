import 'package:serverpod/serverpod.dart';

import '../business/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/notification_service.dart';
import '../utils/validators.dart';

class ReviewEndpoint extends Endpoint {
  /// Creates a rating & review for a completed transaction.
  /// Strictly enforces that the caller participated in the transaction,
  /// the transaction is completed, and they have not already reviewed it.
  Future<Review> createReview(
    Session session, {
    required int transactionId,
    required int rating,
    String? comment,
  }) async {
    final reviewer = await AuthGuard.requireProfile(session);
    if (rating < 1 || rating > 5) {
      throw BookLoopException(
        message: 'Rating must be between 1 and 5 stars.',
        code: 'invalid_rating',
      );
    }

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
      actor: reviewer,
    );

    const reviewableStatuses = {'sold', 'returned', 'completed'};
    if (!reviewableStatuses.contains(tx.status)) {
      throw BookLoopException(
        message: 'You can only review completed transactions.',
        code: 'transaction_not_completed',
      );
    }

    final existing = await Review.db.findFirstRow(
      session,
      where: (t) =>
          t.transactionId.equals(transactionId) &
          t.reviewerId.equals(reviewer.id!),
    );
    if (existing != null) {
      throw BookLoopException(
        message: 'You have already reviewed this transaction.',
        code: 'duplicate_review',
      );
    }

    final reviewedUserId =
        tx.buyerId == reviewer.id ? tx.sellerId : tx.buyerId;

    final review = await Review.db.insertRow(
      session,
      Review(
        transactionId: transactionId,
        reviewerId: reviewer.id!,
        reviewedUserId: reviewedUserId,
        rating: rating,
        comment: Validators.optionalTrimmed(comment, maxLength: 600),
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await NotificationService.notifyUser(
      session,
      userId: reviewedUserId,
      title: 'New $rating★ Review',
      body: '${reviewer.name} rated your campus book deal $rating/5.',
      type: 'system',
      referenceId: review.id,
    );

    return review;
  }

  /// Returns reviews received by a student.
  Future<List<Review>> getReviews(
    Session session,
    int userId, {
    int? page,
    int? pageSize,
  }) async {
    final safePage = Validators.clampPage(page);
    final safeSize = Validators.clampPageSize(pageSize);

    return Review.db.find(
      session,
      where: (t) => t.reviewedUserId.equals(userId),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: safeSize,
      offset: (safePage - 1) * safeSize,
    );
  }
}
