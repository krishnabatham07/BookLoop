import 'package:serverpod/serverpod.dart';

import '../business/auth_guard.dart';
import '../business/listing_hydrator.dart';
import '../generated/protocol.dart';
import '../utils/validators.dart';

class SearchEndpoint extends Endpoint {
  /// Server-side search across title, author, ISBN, subject, and full filter suite
  /// with server-side sorting and pagination.
  Future<PaginatedListings> searchBooks(
    Session session, {
    String? query,
    int? collegeId,
    String? category,
    String? branch,
    int? semester,
    String? condition,
    String? transactionType,
    double? minPrice,
    double? maxPrice,
    String? sortBy,
    int? page,
    int? pageSize,
  }) async {
    final viewer = await AuthGuard.optionalProfile(session);
    final safePage = Validators.clampPage(page);
    final safeSize = Validators.clampPageSize(pageSize);

    Set<int>? matchingBookIds;
    final cleanQuery = query?.trim();
    final cleanCategory = category?.trim();

    if ((cleanQuery != null && cleanQuery.isNotEmpty) ||
        (cleanCategory != null && cleanCategory.isNotEmpty)) {
      final matchingBooks = await Book.db.find(
        session,
        where: (b) {
          Expression<dynamic> expr = Constant.bool(true);
          if (cleanCategory != null && cleanCategory.isNotEmpty) {
            expr = expr & b.category.equals(cleanCategory);
          }
          if (cleanQuery != null && cleanQuery.isNotEmpty) {
            final pattern = '%$cleanQuery%';
            expr =
                expr &
                (b.title.ilike(pattern) |
                    b.author.ilike(pattern) |
                    b.isbn.ilike(pattern) |
                    b.subject.ilike(pattern));
          }
          return expr;
        },
        limit: 500,
      );
      matchingBookIds = matchingBooks.map((b) => b.id!).toSet();
      if (matchingBookIds.isEmpty) {
        return PaginatedListings(
          items: const [],
          totalCount: 0,
          page: safePage,
          pageSize: safeSize,
          hasMore: false,
        );
      }
    }

    Expression<dynamic> buildWhere(ListingTable t) {
      Expression<dynamic> expr = t.status.equals('available');
      if (matchingBookIds != null) {
        expr = expr & t.bookId.inSet(matchingBookIds);
      }
      if (collegeId != null) {
        expr = expr & t.collegeId.equals(collegeId);
      }
      if (branch != null && branch.trim().isNotEmpty) {
        expr = expr & t.branch.equals(branch.trim());
      }
      if (semester != null) {
        expr = expr & t.semester.equals(semester);
      }
      if (condition != null && condition.trim().isNotEmpty) {
        expr = expr & t.condition.equals(condition.trim());
      }
      if (transactionType != null && transactionType.trim().isNotEmpty) {
        expr = expr & t.transactionType.equals(transactionType.trim());
      }
      if (minPrice != null) {
        expr =
            expr &
            ((t.askingPrice >= minPrice) | (t.rentalRate >= minPrice));
      }
      if (maxPrice != null) {
        expr =
            expr &
            ((t.askingPrice <= maxPrice) | (t.rentalRate <= maxPrice));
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

  /// Fast autocomplete suggestions matching book titles, authors, and ISBNs.
  Future<List<String>> getSuggestions(
    Session session,
    String prefix, {
    int? collegeId,
  }) async {
    final trimmed = prefix.trim();
    if (trimmed.length < 2) return [];
    final pattern = '%$trimmed%';

    final books = await Book.db.find(
      session,
      where: (b) =>
          b.title.ilike(pattern) |
          b.author.ilike(pattern) |
          b.isbn.ilike(pattern) |
          b.subject.ilike(pattern),
      limit: 25,
    );

    final suggestions = <String>{};
    final lower = trimmed.toLowerCase();
    for (final b in books) {
      if (b.title.toLowerCase().contains(lower)) suggestions.add(b.title);
      if (b.author.toLowerCase().contains(lower)) suggestions.add(b.author);
      if (b.isbn != null && b.isbn!.toLowerCase().contains(lower)) {
        suggestions.add(b.isbn!);
      }
      if (b.subject != null && b.subject!.toLowerCase().contains(lower)) {
        suggestions.add(b.subject!);
      }
      if (suggestions.length >= 10) break;
    }
    return suggestions.take(10).toList();
  }

  /// Returns available filter facets and price bounds for the selected college.
  Future<SearchFiltersMeta> getFilters(
    Session session, {
    int? collegeId,
  }) async {
    final listings = await Listing.db.find(
      session,
      where: (t) {
        Expression<dynamic> expr = t.status.equals('available');
        if (collegeId != null) {
          expr = expr & t.collegeId.equals(collegeId);
        }
        return expr;
      },
      limit: 500,
    );

    final branches = <String>{};
    final semesters = <int>{};
    var minPrice = double.infinity;
    var maxPrice = 0.0;

    for (final l in listings) {
      if (l.branch != null && l.branch!.isNotEmpty) branches.add(l.branch!);
      if (l.semester != null) semesters.add(l.semester!);
      final price = l.askingPrice ?? l.rentalRate;
      if (price != null) {
        if (price < minPrice) minPrice = price;
        if (price > maxPrice) maxPrice = price;
      }
    }

    return SearchFiltersMeta(
      categories: Validators.allowedCategories.toList(),
      branches: branches.toList()..sort(),
      semesters: semesters.toList()..sort(),
      conditions: Validators.allowedConditions.toList(),
      transactionTypes: Validators.allowedTransactionTypes.toList(),
      minPrice: minPrice.isFinite ? minPrice : 0,
      maxPrice: maxPrice > 0 ? maxPrice : 5000,
    );
  }

  /// Paginated listings for a specific academic category.
  Future<PaginatedListings> getListingsByCategory(
    Session session,
    String category, {
    int? collegeId,
    String? sortBy,
    int? page,
    int? pageSize,
  }) {
    return searchBooks(
      session,
      category: category,
      collegeId: collegeId,
      sortBy: sortBy,
      page: page,
      pageSize: pageSize,
    );
  }
}
