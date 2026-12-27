import 'package:serverpod/serverpod.dart';

import '../business/auth_guard.dart';
import '../generated/protocol.dart';
import '../services/notification_service.dart';
import '../utils/validators.dart';

class OfferEndpoint extends Endpoint {
  static const Set<String> _allowedOfferTypes = {'buy', 'rent', 'exchange'};

  /// Creates a buy/rent/exchange offer on an available listing.
  Future<Offer> createOffer(
    Session session, {
    required int listingId,
    required String offerType,
    double? proposedPrice,
    String? proposedExchangeBook,
    int? rentalDays,
    String? message,
  }) async {
    final buyer = await AuthGuard.requireProfile(session);
    if (!_allowedOfferTypes.contains(offerType)) {
      throw BookLoopException(
        message: 'Invalid offer type: $offerType.',
        code: 'invalid_offer_type',
      );
    }

    final listing = await Listing.db.findById(session, listingId);
    if (listing == null || listing.status != 'available') {
      throw BookLoopException(
        message: 'This book is no longer available for offers.',
        code: 'listing_unavailable',
      );
    }
    if (listing.sellerId == buyer.id) {
      throw BookLoopException(
        message: 'You cannot make an offer on your own listing.',
        code: 'self_offer',
      );
    }

    // Validate offer type matches listing's supported transaction types.
    final allowedForListing = switch (listing.transactionType) {
      'sell' => {'buy'},
      'rent' => {'rent'},
      'exchange' => {'exchange'},
      'sell_or_exchange' => {'buy', 'exchange'},
      _ => <String>{},
    };
    if (!allowedForListing.contains(offerType)) {
      throw BookLoopException(
        message: 'This listing does not support $offerType offers.',
        code: 'incompatible_offer_type',
      );
    }

    if (offerType == 'buy' || offerType == 'rent') {
      Validators.validatePrice(proposedPrice, 'Proposed price', required: true);
      if ((proposedPrice ?? 0) <= 0) {
        throw BookLoopException(
          message: 'Proposed price must be greater than ₹0.',
          code: 'invalid_price',
        );
      }
    }
    if (offerType == 'exchange') {
      Validators.requireNonEmpty(
        proposedExchangeBook ?? '',
        'Proposed exchange book',
        maxLength: 300,
      );
      Validators.validatePrice(proposedPrice, 'Cash adjustment');
    }
    if (offerType == 'rent' &&
        rentalDays != null &&
        (rentalDays < 1 || rentalDays > 365)) {
      throw BookLoopException(
        message: 'Rental duration must be between 1 and 365 days.',
        code: 'invalid_rental_duration',
      );
    }

    final now = DateTime.now().toUtc();
    final offer = await Offer.db.insertRow(
      session,
      Offer(
        listingId: listingId,
        buyerId: buyer.id!,
        sellerId: listing.sellerId,
        proposedPrice: proposedPrice,
        offerType: offerType,
        proposedExchangeBook: Validators.optionalTrimmed(
          proposedExchangeBook,
          maxLength: 300,
        ),
        rentalDays: rentalDays ?? listing.rentalDurationDays,
        message: Validators.optionalTrimmed(message, maxLength: 600),
        status: 'pending',
        createdAt: now,
        updatedAt: now,
      ),
    );

    final summaryText = offerType == 'exchange'
        ? '${buyer.name} proposed exchanging "${offer.proposedExchangeBook}" for "${listing.title}".'
        : '${buyer.name} offered ₹${proposedPrice?.toStringAsFixed(0)} ($offerType) for "${listing.title}".';

    await NotificationService.notifyUser(
      session,
      userId: listing.sellerId,
      title: 'New ${offerType.toUpperCase()} Offer',
      body: summaryText,
      type: 'offer',
      referenceId: offer.id,
    );

    return offer;
  }

  /// Seller accepts or rejects an offer, or buyer withdraws a pending offer.
  /// Accepting atomically locks the listing row in PostgreSQL and creates the
  /// corresponding [BookTransaction] (and [RentalRecord] for rentals) so no two
  /// buyers can simultaneously reserve the same book.
  Future<Offer> respondToOffer(
    Session session, {
    required int offerId,
    required String action,
    String? meetupLocation,
  }) async {
    final actor = await AuthGuard.requireProfile(session);
    const validActions = {'accept', 'reject', 'withdraw'};
    if (!validActions.contains(action)) {
      throw BookLoopException(
        message: 'Invalid offer action: $action.',
        code: 'invalid_action',
      );
    }

    final offer = await Offer.db.findById(session, offerId);
    if (offer == null) {
      throw BookLoopException(message: 'Offer not found.', code: 'not_found');
    }

    if (action == 'withdraw') {
      if (offer.buyerId != actor.id) {
        throw BookLoopException(
          message: 'Only the buyer can withdraw this offer.',
          code: 'forbidden',
        );
      }
      if (offer.status != 'pending') {
        throw BookLoopException(
          message: 'Only pending offers can be withdrawn.',
          code: 'invalid_state',
        );
      }
      return Offer.db.updateRow(
        session,
        offer.copyWith(status: 'withdrawn', updatedAt: DateTime.now().toUtc()),
      );
    }

    if (offer.sellerId != actor.id) {
      throw BookLoopException(
        message: 'Only the seller can accept or reject this offer.',
        code: 'forbidden',
      );
    }
    if (offer.status != 'pending') {
      throw BookLoopException(
        message: 'This offer has already been ${offer.status}.',
        code: 'invalid_state',
      );
    }

    final now = DateTime.now().toUtc();

    if (action == 'reject') {
      final updated = await Offer.db.updateRow(
        session,
        offer.copyWith(status: 'rejected', updatedAt: now),
      );
      await NotificationService.notifyUser(
        session,
        userId: offer.buyerId,
        title: 'Offer Declined',
        body: 'The seller declined your offer.',
        type: 'offer_rejected',
        referenceId: offer.id,
      );
      return updated;
    }

    // Atomic accept with PostgreSQL row lock on the listing.
    final acceptedOffer = await session.db.transaction((transaction) async {
      await session.db.unsafeQuery(
        'SELECT id FROM listing WHERE id = @listingId FOR UPDATE',
        transaction: transaction,
        parameters: QueryParameters.named({'listingId': offer.listingId}),
      );

      final lockedListing = await Listing.db.findById(
        session,
        offer.listingId,
        transaction: transaction,
      );
      if (lockedListing == null || lockedListing.status != 'available') {
        throw BookLoopException(
          message: 'Listing is no longer available to reserve.',
          code: 'already_reserved',
        );
      }

      // Reserve the listing atomically.
      await Listing.db.updateRow(
        session,
        lockedListing.copyWith(status: 'reserved', updatedAt: now),
        transaction: transaction,
      );

      final updatedOffer = await Offer.db.updateRow(
        session,
        offer.copyWith(status: 'accepted', updatedAt: now),
        transaction: transaction,
      );

      // Expire any other competing pending offers on the same listing.
      final competing = await Offer.db.find(
        session,
        where: (t) =>
            t.listingId.equals(offer.listingId) &
            t.status.equals('pending') &
            t.id.notEquals(offer.id!),
        transaction: transaction,
      );
      for (final other in competing) {
        await Offer.db.updateRow(
          session,
          other.copyWith(status: 'expired', updatedAt: now),
          transaction: transaction,
        );
      }

      final txStatus = offer.offerType == 'exchange' ? 'accepted' : 'reserved';
      final createdTx = await BookTransaction.db.insertRow(
        session,
        BookTransaction(
          listingId: offer.listingId,
          buyerId: offer.buyerId,
          sellerId: offer.sellerId,
          offerId: offer.id,
          transactionType: offer.offerType,
          status: txStatus,
          agreedPrice: offer.proposedPrice ?? lockedListing.askingPrice,
          exchangeNotes: offer.proposedExchangeBook,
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

      if (offer.offerType == 'rent') {
        final days = offer.rentalDays ?? lockedListing.rentalDurationDays ?? 30;
        await RentalRecord.db.insertRow(
          session,
          RentalRecord(
            transactionId: createdTx.id!,
            startDate: now,
            expectedReturnDate: now.add(Duration(days: days)),
            actualReturnDate: null,
            depositAmount: lockedListing.securityDeposit ?? 0,
            rentalRate: offer.proposedPrice ?? lockedListing.rentalRate ?? 0,
            buyerConfirmedReturn: false,
            sellerConfirmedReturn: false,
            status: 'reserved',
          ),
          transaction: transaction,
        );
      }

      return updatedOffer;
    });

    await NotificationService.notifyUser(
      session,
      userId: offer.buyerId,
      title: 'Offer Accepted!',
      body: 'Your offer was accepted. Coordinate your campus meetup to complete handover.',
      type: 'offer_accepted',
      referenceId: offer.id,
    );

    return acceptedOffer;
  }

  /// Returns all offers where the authenticated user is either buyer or seller.
  Future<List<OfferDetail>> getOffers(
    Session session, {
    String? roleFilter,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    final offers = await Offer.db.find(
      session,
      where: (t) {
        if (roleFilter == 'sent') return t.buyerId.equals(user.id!);
        if (roleFilter == 'received') return t.sellerId.equals(user.id!);
        return t.buyerId.equals(user.id!) | t.sellerId.equals(user.id!);
      },
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: 100,
    );
    return _hydrateOffers(session, offers);
  }

  /// Returns all offers for a specific listing (only accessible to the listing owner).
  Future<List<OfferDetail>> getOffersForListing(
    Session session,
    int listingId,
  ) async {
    final user = await AuthGuard.requireProfile(session);
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null) {
      throw BookLoopException(message: 'Listing not found.', code: 'not_found');
    }
    AuthGuard.requireOwner(ownerId: listing.sellerId, actor: user);

    final offers = await Offer.db.find(
      session,
      where: (t) => t.listingId.equals(listingId),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
    );
    return _hydrateOffers(session, offers);
  }

  Future<List<OfferDetail>> _hydrateOffers(
    Session session,
    List<Offer> offers,
  ) async {
    if (offers.isEmpty) return [];
    final listingIds = offers.map((o) => o.listingId).toSet();
    final userIds = {
      ...offers.map((o) => o.buyerId),
      ...offers.map((o) => o.sellerId),
    };

    final results = await Future.wait([
      Listing.db.find(session, where: (t) => t.id.inSet(listingIds)),
      ListingImage.db.find(
        session,
        where: (t) => t.listingId.inSet(listingIds),
        orderBy: (t) => t.displayOrder,
      ),
      UserProfile.db.find(session, where: (t) => t.id.inSet(userIds)),
    ]);

    final listings = {for (final l in results[0] as List<Listing>) l.id!: l};
    final firstImg = <int, String>{};
    for (final img in results[1] as List<ListingImage>) {
      firstImg.putIfAbsent(img.listingId, () => img.imageUrl);
    }
    final users = {for (final u in results[2] as List<UserProfile>) u.id!: u};

    final details = <OfferDetail>[];
    for (final o in offers) {
      final listing = listings[o.listingId];
      final buyer = users[o.buyerId];
      final seller = users[o.sellerId];
      if (listing == null || buyer == null || seller == null) continue;
      details.add(
        OfferDetail(
          offer: o,
          listing: listing,
          listingImageUrl: firstImg[o.listingId],
          buyer: buyer.copyWith(fcmToken: null),
          seller: seller.copyWith(fcmToken: null),
        ),
      );
    }
    return details;
  }
}
