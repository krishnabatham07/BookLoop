import 'package:serverpod/serverpod.dart';

import '../business/auth_guard.dart';
import '../business/listing_hydrator.dart';
import '../generated/protocol.dart';
import '../utils/validators.dart';

class ListingEndpoint extends Endpoint {
  /// Creates a new academic book listing with its [Book] metadata and ordered images.
  Future<ListingDetail> createListing(
    Session session,
    ListingInput input,
  ) async {
    final seller = await AuthGuard.requireProfile(session);
    Validators.validateListingInput(input);

    final college = await College.db.findById(session, input.collegeId);
    if (college == null || !college.isActive) {
      throw BookLoopException(
        message: 'Selected college is not active.',
        code: 'invalid_college',
      );
    }

    final cleanTitle = Validators.requireNonEmpty(input.title, 'Book title', maxLength: 180);
    final cleanAuthor = Validators.requireNonEmpty(input.author, 'Author', maxLength: 120);
    final cleanDesc = Validators.requireNonEmpty(input.description, 'Description', maxLength: 2500);
    final cleanIsbn = Validators.validateIsbn(input.isbn);
    final now = DateTime.now().toUtc();

    final createdListing = await session.db.transaction((transaction) async {
      final book = await Book.db.insertRow(
        session,
        Book(
          title: cleanTitle,
          author: cleanAuthor,
          isbn: cleanIsbn,
          edition: Validators.optionalTrimmed(input.edition, maxLength: 60),
          category: input.category,
          subject: Validators.optionalTrimmed(input.subject, maxLength: 120),
        ),
        transaction: transaction,
      );

      final listing = await Listing.db.insertRow(
        session,
        Listing(
          sellerId: seller.id!,
          bookId: book.id!,
          title: cleanTitle,
          description: cleanDesc,
          transactionType: input.transactionType,
          condition: input.condition,
          originalPrice: input.originalPrice,
          askingPrice: input.askingPrice,
          isNegotiable: input.isNegotiable,
          rentalRate: input.rentalRate,
          rentalDurationDays: input.rentalDurationDays,
          securityDeposit: input.securityDeposit,
          returnConditions: Validators.optionalTrimmed(
            input.returnConditions,
            maxLength: 500,
          ),
          exchangePreferredBooks: Validators.optionalTrimmed(
            input.exchangePreferredBooks,
            maxLength: 500,
          ),
          exchangePreferredCategories: Validators.optionalTrimmed(
            input.exchangePreferredCategories,
            maxLength: 300,
          ),
          exchangeCashAdjustment: input.exchangeCashAdjustment,
          collegeId: input.collegeId,
          branch: Validators.optionalTrimmed(input.branch, maxLength: 100),
          semester: input.semester,
          status: 'available',
          isFeatured: false,
          viewCount: 0,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      for (var i = 0; i < input.imageUrls.length; i++) {
        final url = input.imageUrls[i].trim();
        if (url.isEmpty) continue;
        final storagePath = i < input.storagePaths.length
            ? Validators.optionalTrimmed(input.storagePaths[i], maxLength: 400)
            : null;
        await ListingImage.db.insertRow(
          session,
          ListingImage(
            listingId: listing.id!,
            imageUrl: url,
            storagePath: storagePath,
            displayOrder: i,
          ),
          transaction: transaction,
        );
      }

      return listing;
    });

    final detail = await ListingHydrator.hydrateOne(
      session,
      createdListing,
      viewerProfileId: seller.id,
    );
    if (detail == null) {
      throw BookLoopException(
        message: 'Failed to load created listing.',
        code: 'internal_error',
      );
    }
    return detail;
  }

  /// Updates an existing listing owned by the authenticated user.
  Future<ListingDetail> updateListing(
    Session session,
    int listingId,
    ListingInput input,
  ) async {
    final actor = await AuthGuard.requireProfile(session);
    final existing = await Listing.db.findById(session, listingId);
    if (existing == null) {
      throw BookLoopException(message: 'Listing not found.', code: 'not_found');
    }
    AuthGuard.requireOwner(ownerId: existing.sellerId, actor: actor);

    if (existing.status == 'sold' || existing.status == 'removed') {
      throw BookLoopException(
        message: 'Cannot edit a listing that is ${existing.status}.',
        code: 'invalid_state',
      );
    }

    Validators.validateListingInput(input);
    final college = await College.db.findById(session, input.collegeId);
    if (college == null || !college.isActive) {
      throw BookLoopException(
        message: 'Selected college is not active.',
        code: 'invalid_college',
      );
    }

    final cleanTitle = Validators.requireNonEmpty(input.title, 'Book title', maxLength: 180);
    final cleanAuthor = Validators.requireNonEmpty(input.author, 'Author', maxLength: 120);
    final cleanDesc = Validators.requireNonEmpty(input.description, 'Description', maxLength: 2500);
    final cleanIsbn = Validators.validateIsbn(input.isbn);
    final now = DateTime.now().toUtc();

    final updatedListing = await session.db.transaction((transaction) async {
      final book = await Book.db.findById(
        session,
        existing.bookId,
        transaction: transaction,
      );
      if (book != null) {
        await Book.db.updateRow(
          session,
          book.copyWith(
            title: cleanTitle,
            author: cleanAuthor,
            isbn: cleanIsbn,
            edition: Validators.optionalTrimmed(input.edition, maxLength: 60),
            category: input.category,
            subject: Validators.optionalTrimmed(input.subject, maxLength: 120),
          ),
          transaction: transaction,
        );
      }

      final updated = await Listing.db.updateRow(
        session,
        existing.copyWith(
          title: cleanTitle,
          description: cleanDesc,
          transactionType: input.transactionType,
          condition: input.condition,
          originalPrice: input.originalPrice,
          askingPrice: input.askingPrice,
          isNegotiable: input.isNegotiable,
          rentalRate: input.rentalRate,
          rentalDurationDays: input.rentalDurationDays,
          securityDeposit: input.securityDeposit,
          returnConditions: Validators.optionalTrimmed(
            input.returnConditions,
            maxLength: 500,
          ),
          exchangePreferredBooks: Validators.optionalTrimmed(
            input.exchangePreferredBooks,
            maxLength: 500,
          ),
          exchangePreferredCategories: Validators.optionalTrimmed(
            input.exchangePreferredCategories,
            maxLength: 300,
          ),
          exchangeCashAdjustment: input.exchangeCashAdjustment,
          collegeId: input.collegeId,
          branch: Validators.optionalTrimmed(input.branch, maxLength: 100),
          semester: input.semester,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await ListingImage.db.deleteWhere(
        session,
        where: (t) => t.listingId.equals(listingId),
        transaction: transaction,
      );
      for (var i = 0; i < input.imageUrls.length; i++) {
        final url = input.imageUrls[i].trim();
        if (url.isEmpty) continue;
        final storagePath = i < input.storagePaths.length
            ? Validators.optionalTrimmed(input.storagePaths[i], maxLength: 400)
            : null;
        await ListingImage.db.insertRow(
          session,
          ListingImage(
            listingId: listingId,
            imageUrl: url,
            storagePath: storagePath,
            displayOrder: i,
          ),
          transaction: transaction,
        );
      }
      return updated;
    });

    final detail = await ListingHydrator.hydrateOne(
      session,
      updatedListing,
      viewerProfileId: actor.id,
    );
    if (detail == null) {
      throw BookLoopException(
        message: 'Failed to load updated listing.',
        code: 'internal_error',
      );
    }
    return detail;
  }

  /// Deletes (or soft-removes when linked to transaction history) a listing owned by the caller.
  Future<bool> deleteListing(Session session, int listingId) async {
    final actor = await AuthGuard.requireProfile(session);
    final existing = await Listing.db.findById(session, listingId);
    if (existing == null) {
      throw BookLoopException(message: 'Listing not found.', code: 'not_found');
    }
    AuthGuard.requireOwner(ownerId: existing.sellerId, actor: actor);

    final activeTxCount = await BookTransaction.db.count(
      session,
      where: (t) =>
          t.listingId.equals(listingId) &
          t.status.notInSet({'cancelled', 'sold', 'returned', 'completed'}),
    );
    if (activeTxCount > 0) {
      throw BookLoopException(
        message: 'Cannot delete a listing with an active transaction.',
        code: 'active_transaction',
      );
    }

    final anyTxCount = await BookTransaction.db.count(
      session,
      where: (t) => t.listingId.equals(listingId),
    );
    if (anyTxCount > 0) {
      await Listing.db.updateRow(
        session,
        existing.copyWith(
          status: 'removed',
          updatedAt: DateTime.now().toUtc(),
        ),
      );
      return true;
    }

    // Clean up stored image objects best-effort.
    final images = await ListingImage.db.find(
      session,
      where: (t) => t.listingId.equals(listingId),
    );
    for (final img in images) {
      if (img.storagePath != null && img.storagePath!.isNotEmpty) {
        try {
          await session.storage.deleteFile(
            storageId: 'public',
            path: img.storagePath!,
          );
        } catch (_) {}
      }
    }

    await Listing.db.deleteRow(session, existing);
    return true;
  }

  /// Returns full details for a single listing and increments its view counter.
  Future<ListingDetail> getListingById(Session session, int listingId) async {
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null || listing.status == 'removed') {
      throw BookLoopException(message: 'Listing not found.', code: 'not_found');
    }
    final viewer = await AuthGuard.optionalProfile(session);

    var current = listing;
    if (viewer == null || viewer.id != listing.sellerId) {
      current = await Listing.db.updateRow(
        session,
        listing.copyWith(viewCount: listing.viewCount + 1),
      );
    }

    final detail = await ListingHydrator.hydrateOne(
      session,
      current,
      viewerProfileId: viewer?.id,
    );
    if (detail == null) {
      throw BookLoopException(message: 'Listing not found.', code: 'not_found');
    }
    return detail;
  }

  /// Paginated feed of available listings filtered on the server.
  Future<PaginatedListings> getListings(
    Session session, {
    int? collegeId,
    String? transactionType,
    String? condition,
    String? sortBy,
    int? page,
    int? pageSize,
  }) async {
    final viewer = await AuthGuard.optionalProfile(session);
    final safePage = Validators.clampPage(page);
    final safeSize = Validators.clampPageSize(pageSize);

    Expression<dynamic> buildWhere(ListingTable t) {
      Expression<dynamic> expr = t.status.equals('available');
      if (collegeId != null) {
        expr = expr & t.collegeId.equals(collegeId);
      }
      if (transactionType != null && transactionType.isNotEmpty) {
        expr = expr & t.transactionType.equals(transactionType);
      }
      if (condition != null && condition.isNotEmpty) {
        expr = expr & t.condition.equals(condition);
      }
      return expr;
    }

    final totalCount = await Listing.db.count(session, where: buildWhere);

    final orderDesc = sortBy != 'price_asc';
    Column<dynamic> orderBy(ListingTable t) {
      if (sortBy == 'price_asc' || sortBy == 'price_desc') {
        return t.askingPrice;
      }
      return t.createdAt;
    }

    final rows = await Listing.db.find(
      session,
      where: buildWhere,
      orderBy: orderBy,
      orderDescending: orderDesc,
      limit: safeSize,
      offset: (safePage - 1) * safeSize,
    );

    final items = await ListingHydrator.hydrateMany(
      session,
      rows,
      viewerProfileId: viewer?.id,
    );

    return PaginatedListings(
      items: items,
      totalCount: totalCount,
      page: safePage,
      pageSize: safeSize,
      hasMore: (safePage * safeSize) < totalCount,
    );
  }

  /// Featured listings (or top viewed recent listings when none explicitly featured).
  Future<List<ListingDetail>> getFeaturedListings(
    Session session, {
    int? collegeId,
    int limit = 8,
  }) async {
    final viewer = await AuthGuard.optionalProfile(session);
    final safeLimit = limit.clamp(1, 20);

    var rows = await Listing.db.find(
      session,
      where: (t) {
        Expression<dynamic> expr =
            t.status.equals('available') & t.isFeatured.equals(true);
        if (collegeId != null) {
          expr = expr & t.collegeId.equals(collegeId);
        }
        return expr;
      },
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: safeLimit,
    );

    if (rows.isEmpty) {
      rows = await Listing.db.find(
        session,
        where: (t) {
          Expression<dynamic> expr = t.status.equals('available');
          if (collegeId != null) {
            expr = expr & t.collegeId.equals(collegeId);
          }
          return expr;
        },
        orderBy: (t) => t.viewCount,
        orderDescending: true,
        limit: safeLimit,
      );
    }

    return ListingHydrator.hydrateMany(
      session,
      rows,
      viewerProfileId: viewer?.id,
    );
  }

  /// Recommended listings tailored to the authenticated student's college and branch.
  Future<List<ListingDetail>> getRecommendedListings(
    Session session, {
    int? collegeId,
    int limit = 10,
  }) async {
    final viewer = await AuthGuard.optionalProfile(session);
    final safeLimit = limit.clamp(1, 20);
    final targetCollegeId = collegeId ?? viewer?.collegeId;

    var rows = await Listing.db.find(
      session,
      where: (t) {
        Expression<dynamic> expr = t.status.equals('available');
        if (targetCollegeId != null) {
          expr = expr & t.collegeId.equals(targetCollegeId);
        }
        if (viewer != null) {
          expr = expr & t.sellerId.notEquals(viewer.id!);
          if (viewer.branch != null && viewer.branch!.isNotEmpty) {
            expr = expr & t.branch.equals(viewer.branch!);
          }
        }
        return expr;
      },
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: safeLimit,
    );

    // Fallback to same college without branch restriction if branch matches are sparse.
    if (rows.length < 4 && targetCollegeId != null) {
      rows = await Listing.db.find(
        session,
        where: (t) {
          Expression<dynamic> expr =
              t.status.equals('available') & t.collegeId.equals(targetCollegeId);
          if (viewer != null) {
            expr = expr & t.sellerId.notEquals(viewer.id!);
          }
          return expr;
        },
        orderBy: (t) => t.createdAt,
        orderDescending: true,
        limit: safeLimit,
      );
    }

    return ListingHydrator.hydrateMany(
      session,
      rows,
      viewerProfileId: viewer?.id,
    );
  }

  /// Returns all listings posted by the currently authenticated student.
  Future<List<ListingDetail>> getMyListings(
    Session session, {
    String? status,
  }) async {
    final seller = await AuthGuard.requireProfile(session);
    final rows = await Listing.db.find(
      session,
      where: (t) {
        Expression<dynamic> expr =
            t.sellerId.equals(seller.id!) & t.status.notEquals('removed');
        if (status != null && status.isNotEmpty) {
          expr = expr & t.status.equals(status);
        }
        return expr;
      },
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: 100,
    );
    return ListingHydrator.hydrateMany(
      session,
      rows,
      viewerProfileId: seller.id,
    );
  }

  /// Updates listing availability status (strictly owner or admin).
  Future<ListingDetail> updateListingStatus(
    Session session,
    int listingId,
    String status,
  ) async {
    final actor = await AuthGuard.requireProfile(session);
    if (!Validators.allowedListingStatuses.contains(status)) {
      throw BookLoopException(
        message: 'Invalid listing status: $status.',
        code: 'invalid_status',
      );
    }

    final existing = await Listing.db.findById(session, listingId);
    if (existing == null) {
      throw BookLoopException(message: 'Listing not found.', code: 'not_found');
    }
    AuthGuard.requireOwner(ownerId: existing.sellerId, actor: actor);

    final updated = await Listing.db.updateRow(
      session,
      existing.copyWith(status: status, updatedAt: DateTime.now().toUtc()),
    );
    final detail = await ListingHydrator.hydrateOne(
      session,
      updated,
      viewerProfileId: actor.id,
    );
    return detail!;
  }
}
