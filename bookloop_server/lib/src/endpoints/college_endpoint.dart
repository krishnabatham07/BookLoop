import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/college_seed_service.dart';

class CollegeEndpoint extends Endpoint {
  /// Lists all active colleges sorted alphabetically.
  Future<List<College>> getColleges(Session session) async {
    await CollegeSeedService.seedIfEmpty(session);
    return College.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.name,
    );
  }

  /// Searches active colleges by name or city.
  Future<List<College>> searchColleges(Session session, String query) async {
    await CollegeSeedService.seedIfEmpty(session);
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return getColleges(session);
    }
    final pattern = '%$trimmed%';
    return College.db.find(
      session,
      where: (t) =>
          t.isActive.equals(true) &
          (t.name.ilike(pattern) | t.city.ilike(pattern)),
      orderBy: (t) => t.name,
      limit: 30,
    );
  }

  /// Returns details for a specific college.
  Future<College> getCollegeDetails(Session session, int collegeId) async {
    final college = await College.db.findById(session, collegeId);
    if (college == null) {
      throw BookLoopException(
        message: 'College not found.',
        code: 'not_found',
      );
    }
    return college;
  }
}
