import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Idempotent initial seed for campus colleges so onboarding and discovery
/// have real college records on first boot (single-college launch ready + multi-college scalable).
abstract final class CollegeSeedService {
  static final List<({String name, String city, String? emailDomain})>
  defaultColleges = [
    (
      name: 'National Institute of Technology, Trichy',
      city: 'Tiruchirappalli',
      emailDomain: 'nitt.edu',
    ),
    (
      name: 'Indian Institute of Technology, Delhi',
      city: 'New Delhi',
      emailDomain: 'iitd.ac.in',
    ),
    (
      name: 'Indian Institute of Technology, Bombay',
      city: 'Mumbai',
      emailDomain: 'iitb.ac.in',
    ),
    (
      name: 'Vellore Institute of Technology',
      city: 'Vellore',
      emailDomain: 'vitstudent.ac.in',
    ),
    (
      name: 'Delhi Technological University',
      city: 'New Delhi',
      emailDomain: 'dtu.ac.in',
    ),
    (
      name: 'Birla Institute of Technology and Science, Pilani',
      city: 'Pilani',
      emailDomain: 'pilani.bits-pilani.ac.in',
    ),
    (
      name: 'RV College of Engineering',
      city: 'Bengaluru',
      emailDomain: 'rvce.edu.in',
    ),
    (
      name: 'SRM Institute of Science and Technology',
      city: 'Chennai',
      emailDomain: 'srmist.edu.in',
    ),
    (
      name: 'Manipal Institute of Technology',
      city: 'Manipal',
      emailDomain: 'learner.manipal.edu',
    ),
    (
      name: 'College of Engineering, Pune',
      city: 'Pune',
      emailDomain: null,
    ),
  ];

  static Future<void> seedIfEmpty(Session session) async {
    final existingCount = await College.db.count(session);
    if (existingCount > 0) return;

    final now = DateTime.now().toUtc();
    for (final c in defaultColleges) {
      await College.db.insertRow(
        session,
        College(
          name: c.name,
          city: c.city,
          emailDomain: c.emailDomain,
          isActive: true,
          createdAt: now,
        ),
      );
    }
    session.log('[BookLoop] Seeded ${defaultColleges.length} initial colleges.');
  }
}
