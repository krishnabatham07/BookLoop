import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Batch-hydrates [Listing] rows into complete [ListingDetail] DTOs without N+1 queries.
abstract final class ListingHydrator {
  static Future<List<ListingDetail>> hydrateMany(
    Session session,
    List<Listing> listings, {
    int? viewerProfileId,
  }) async {
    if (listings.isEmpty) return [];

    final listingIds = listings.map((l) => l.id!).toSet();
    final bookIds = listings.map((l) => l.bookId).toSet();
    final sellerIds = listings.map((l) => l.sellerId).toSet();
    final collegeIds = listings.map((l) => l.collegeId).toSet();

    final results = await Future.wait([
      Book.db.find(session, where: (t) => t.id.inSet(bookIds)),
      ListingImage.db.find(
        session,
        where: (t) => t.listingId.inSet(listingIds),
        orderBy: (t) => t.displayOrder,
      ),
      UserProfile.db.find(session, where: (t) => t.id.inSet(sellerIds)),
      College.db.find(session, where: (t) => t.id.inSet(collegeIds)),
      Review.db.find(session, where: (t) => t.reviewedUserId.inSet(sellerIds)),
      if (viewerProfileId != null)
        Favourite.db.find(
          session,
          where: (t) =>
              t.userId.equals(viewerProfileId) &
              t.listingId.inSet(listingIds),
        )
      else
        Future.value(<Favourite>[]),
    ]);

    final books = {for (final b in results[0] as List<Book>) b.id!: b};
    final imagesByListing = <int, List<ListingImage>>{};
    for (final img in results[1] as List<ListingImage>) {
      imagesByListing.putIfAbsent(img.listingId, () => []).add(img);
    }
    final sellers = {
      for (final s in results[2] as List<UserProfile>) s.id!: s,
    };
    final colleges = {for (final c in results[3] as List<College>) c.id!: c};
    final reviewsBySeller = <int, List<Review>>{};
    for (final r in results[4] as List<Review>) {
      reviewsBySeller.putIfAbsent(r.reviewedUserId, () => []).add(r);
    }
    final favListingIds = {
      for (final f in results[5] as List<Favourite>) f.listingId,
    };

    final details = <ListingDetail>[];
    for (final listing in listings) {
      final book = books[listing.bookId];
      final seller = sellers[listing.sellerId];
      final college = colleges[listing.collegeId];
      if (book == null || seller == null || college == null) continue;

      final sellerReviews = reviewsBySeller[seller.id!] ?? const <Review>[];
      final avgRating = sellerReviews.isEmpty
          ? 0.0
          : sellerReviews.fold<int>(0, (sum, r) => sum + r.rating) /
                sellerReviews.length;

      details.add(
        ListingDetail(
          listing: listing,
          book: book,
          images: imagesByListing[listing.id!] ?? const [],
          seller: _sanitizePublicProfile(seller),
          college: college,
          isFavourite: favListingIds.contains(listing.id),
          sellerAverageRating: avgRating,
          sellerReviewCount: sellerReviews.length,
        ),
      );
    }
    return details;
  }

  static Future<ListingDetail?> hydrateOne(
    Session session,
    Listing listing, {
    int? viewerProfileId,
  }) async {
    final list = await hydrateMany(
      session,
      [listing],
      viewerProfileId: viewerProfileId,
    );
    return list.isEmpty ? null : list.first;
  }

  /// Strips private fields like FCM token before returning another user's profile.
  static UserProfile _sanitizePublicProfile(UserProfile p) {
    return p.copyWith(fcmToken: null);
  }
}
