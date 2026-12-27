import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/client_provider.dart';

final collegesProvider = FutureProvider<List<College>>((ref) async {
  final client = ref.watch(clientProvider);
  return client.college.getColleges();
});

final collegeSearchProvider = FutureProvider.family<List<College>, String>((
  ref,
  query,
) async {
  final client = ref.watch(clientProvider);
  if (query.trim().isEmpty) {
    return client.college.getColleges();
  }
  return client.college.searchColleges(query.trim());
});
