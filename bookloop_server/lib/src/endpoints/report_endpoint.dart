import 'package:serverpod/serverpod.dart';

import '../business/auth_guard.dart';
import '../generated/protocol.dart';
import '../utils/validators.dart';

class ReportEndpoint extends Endpoint {
  /// Submits a moderation report for a listing.
  Future<Report> reportListing(
    Session session, {
    required int listingId,
    required String reason,
    String? description,
  }) async {
    final reporter = await AuthGuard.requireProfile(session);
    final listing = await Listing.db.findById(session, listingId);
    if (listing == null || listing.status == 'removed') {
      throw BookLoopException(message: 'Listing not found.', code: 'not_found');
    }
    if (listing.sellerId == reporter.id) {
      throw BookLoopException(
        message: 'You cannot report your own listing.',
        code: 'self_report',
      );
    }

    final cleanReason = Validators.requireNonEmpty(
      reason,
      'Reason',
      maxLength: 140,
    );

    // Prevent duplicate open reports by the same student for the same listing.
    final duplicate = await Report.db.findFirstRow(
      session,
      where: (t) =>
          t.reporterId.equals(reporter.id!) &
          t.listingId.equals(listingId) &
          t.status.equals('open'),
    );
    if (duplicate != null) {
      throw BookLoopException(
        message: 'You already have an open report for this listing.',
        code: 'duplicate_report',
      );
    }

    return Report.db.insertRow(
      session,
      Report(
        reporterId: reporter.id!,
        listingId: listingId,
        reason: cleanReason,
        description: Validators.optionalTrimmed(description, maxLength: 1000),
        status: 'open',
        adminNotes: null,
        createdAt: DateTime.now().toUtc(),
        resolvedAt: null,
      ),
    );
  }

  /// Returns reports submitted by the currently authenticated student.
  Future<List<Report>> getMyReports(Session session) async {
    final user = await AuthGuard.requireProfile(session);
    return Report.db.find(
      session,
      where: (t) => t.reporterId.equals(user.id!),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: 50,
    );
  }
}
