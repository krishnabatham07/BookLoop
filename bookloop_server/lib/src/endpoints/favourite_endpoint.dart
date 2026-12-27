import 'package:serverpod/serverpod.dart';

import '../business/auth_guard.dart';
import '../business/listing_hydrator.dart';
import '../generated/protocol.dart';
import '../utils/validators.dart';

class FavouriteEndpoint extends Endpoint {
  /// Adds a listing to the authenticated user's favourites (idempotent).
  Future<bool> addFavourite(Session session, int listingId) async {
    final user = await AuthGuard.requireProfile(session);
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null || listing.status == 'removed') {
      throw BookLoopException(message: 'Listing not found.', code: 'not_found');
    }

    final existing = await Favourite.db.findFirstRow(
      session,
      where: (t) =>
          t.userId.equals(user.id!) & t.listingId.equals(listingId),
    );
    if (existing != null) return true;

    await Favourite.db.insertRow(
      session,
      Favourite(
        userId: user.id!,
        listingId: listingId,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return true;
  }

  /// Removes a listing from the authenticated user's favourites.
  Future<bool> removeFavourite(Session session, int listingId) async {
    final user = await AuthGuard.requireProfile(session);
    await Favourite.db.deleteWhere(
      session,
      where: (t) =>
          t.userId.equals(user.id!) & t.listingId.equals(listingId),
    );
    return true;
  }

  /// Checks whether the authenticated user has favourited a listing.
  Future<bool> isFavourite(Session session, int listingId) async {
    final user = await AuthGuard.optionalProfile(session);
    if (user == null) return false;
    final row = await Favourite.db.findFirstRow(
      session,
      where: (t) =>
          t.userId.equals(user.id!) & t.listingId.equals(listingId),
    );
    return row != null;
  }

  /// Paginated list of the authenticated user's favourited listings.
  Future<PaginatedListings> getMyFavourites(
    Session session, {
    int? page,
    int? pageSize,
  }) async {
    final user = await AuthGuard.requireProfile(session);
    final safePage = Validators.clampPage(page);
    final safeSize = Validators.clampPageSize(pageSize);

    final totalCount = await Favourite.db.count(
      session,
      where: (t) => t.userId.equals(user.id!),
    );
    final favs = await Favourite.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: safeSize,
      offset: (safePage - 1) * safeSize,
    );

    if (favs.isEmpty) {
      return PaginatedListings(
        items: const [],
        totalCount: totalCount,
        page: safePage,
        pageSize: safeSize,
        hasMore: false,
      );
    }

    final listingIds = favs.map((f) => f.listingId).toSet();
    final listings = await Listing.db.find(
      session,
      where: (t) => t.id.inSet(listingIds) & t.status.notEquals('removed'),
    );
    final byId = {for (final l in listings) l.id!: l};
    final orderedListings = [
      for (final f in favs)
        if (byId.containsKey(f.listingId)) byId[f.listingId]!,
    ];

    final hydrated = await ListingHydrator.hydrateMany(
      session,
      orderedListings,
      viewerProfileId: user.id,
    );

    return PaginatedListings(
      items: hydrated,
      totalCount: totalCount,
      page: safePage,
      pageSize: safeSize,
      hasMore: (safePage * safeSize) < totalCount,
    );
  }
}
