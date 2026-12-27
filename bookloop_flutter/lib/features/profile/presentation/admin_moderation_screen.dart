import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/client_provider.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/error_state_widget.dart';

final adminStatsProvider = FutureProvider<AdminStats>((ref) async {
  return ref.watch(clientProvider).admin.getPlatformStats();
});

final adminPendingVerificationsProvider = FutureProvider<List<UserProfile>>((
  ref,
) async {
  return ref.watch(clientProvider).admin.getPendingVerifications();
});

final adminReportsProvider = FutureProvider<List<Report>>((ref) async {
  return ref.watch(clientProvider).admin.getReports(status: 'open');
});

class AdminModerationScreen extends ConsumerWidget {
  const AdminModerationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(adminStatsProvider);
    final pendingAsync = ref.watch(adminPendingVerificationsProvider);
    final reportsAsync = ref.watch(adminReportsProvider);

    void refreshAll() {
      ref.invalidate(adminStatsProvider);
      ref.invalidate(adminPendingVerificationsProvider);
      ref.invalidate(adminReportsProvider);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Admin Moderation'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: refreshAll,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => refreshAll(),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            statsAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (err, _) =>
                  ErrorStateWidget(error: err, onRetry: refreshAll),
              data: (s) => GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2.1,
                children: [
                  _StatTile('Total Students', '${s.totalUsers}'),
                  _StatTile('Verified', '${s.verifiedUsers}'),
                  _StatTile('Active Listings', '${s.activeListings}'),
                  _StatTile('Open Reports', '${s.openReports}'),
                  _StatTile('Pending Verify', '${s.pendingVerifications}'),
                  _StatTile('Completed Deals', '${s.completedTransactions}'),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              'Pending Student Verifications',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 8),
            pendingAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text(formatErrorMessage(e)),
              data: (users) {
                if (users.isEmpty) {
                  return const Text(
                    'No pending verification requests.',
                    style: TextStyle(color: AppColors.textSecondary),
                  );
                }
                return Column(
                  children: [
                    for (final u in users)
                      Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          title: Text(
                            u.name,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(
                            '${u.email}\n${u.verificationNotes ?? "No ID note provided"}',
                          ),
                          isThreeLine: true,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.check_circle_rounded,
                                  color: AppColors.emerald,
                                ),
                                onPressed: () async {
                                  await ref
                                      .read(clientProvider)
                                      .admin
                                      .setStudentVerification(
                                        userId: u.id!,
                                        approve: true,
                                      );
                                  refreshAll();
                                },
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.cancel_rounded,
                                  color: AppColors.error,
                                ),
                                onPressed: () async {
                                  await ref
                                      .read(clientProvider)
                                      .admin
                                      .setStudentVerification(
                                        userId: u.id!,
                                        approve: false,
                                      );
                                  refreshAll();
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),
            const Text(
              'Open Listing Reports',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 8),
            reportsAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text(formatErrorMessage(e)),
              data: (reports) {
                if (reports.isEmpty) {
                  return const Text(
                    'No open reports.',
                    style: TextStyle(color: AppColors.textSecondary),
                  );
                }
                return Column(
                  children: [
                    for (final r in reports)
                      Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Listing #${r.listingId} — ${r.reason}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              if (r.description != null) ...[
                                const SizedBox(height: 4),
                                Text(r.description!),
                              ],
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () async {
                                        await ref
                                            .read(clientProvider)
                                            .admin
                                            .resolveReport(
                                              reportId: r.id!,
                                              status: 'dismissed',
                                              removeListing: false,
                                            );
                                        refreshAll();
                                      },
                                      child: const Text('Dismiss'),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.error,
                                      ),
                                      onPressed: () async {
                                        await ref
                                            .read(clientProvider)
                                            .admin
                                            .resolveReport(
                                              reportId: r.id!,
                                              status: 'resolved',
                                              removeListing: true,
                                            );
                                        refreshAll();
                                      },
                                      child: const Text('Remove Listing'),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  const _StatTile(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.navy,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
