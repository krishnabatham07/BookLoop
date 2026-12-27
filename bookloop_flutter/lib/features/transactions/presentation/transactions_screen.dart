import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/client_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../core/widgets/error_state_widget.dart';
import '../../../core/widgets/filter_chip_widget.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../../auth/providers/auth_provider.dart';

final transactionsProvider =
    FutureProvider.family<List<TransactionDetail>, String?>((
      ref,
      filter,
    ) async {
      final client = ref.watch(clientProvider);
      return client.transaction.getMyTransactions(filter: filter);
    });

class TransactionsScreen extends ConsumerStatefulWidget {
  const TransactionsScreen({super.key});

  @override
  ConsumerState<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen> {
  String? _filter;

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(transactionsProvider(_filter));
    final myId = ref.watch(authStateProvider).profile?.id;

    return Scaffold(
      appBar: AppBar(title: const Text('My Transactions & Rentals')),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              children: [
                for (final (String? key, String label) in const [
                  (null, 'All'),
                  ('buying', 'Buying'),
                  ('selling', 'Selling'),
                  ('rent', 'Rentals'),
                  ('exchange', 'Exchanges'),
                ]) ...[
                  BookFilterChip(
                    label: label,
                    selected: _filter == key,
                    onTap: () => setState(() => _filter = key),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async =>
                  ref.invalidate(transactionsProvider(_filter)),
              child: async.when(
                loading: () => const ListSkeleton(),
                error: (err, _) => ErrorStateWidget(
                  error: err,
                  onRetry: () => ref.invalidate(transactionsProvider(_filter)),
                ),
                data: (items) {
                  if (items.isEmpty) {
                    return EmptyStateWidget(
                      icon: Icons.receipt_long_outlined,
                      title: 'No Transactions Yet',
                      message:
                          'Reserved books, active textbook rentals, and book exchanges will appear here.',
                      actionLabel: 'Browse Books',
                      onAction: () => context.go('/home'),
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(14),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (_, idx) {
                      final d = items[idx];
                      final tx = d.transaction;
                      final isBuyer = tx.buyerId == myId;
                      final otherName = isBuyer ? d.seller.name : d.buyer.name;

                      return InkWell(
                        onTap: () async {
                          await context.push('/transactions/${tx.id}');
                          ref.invalidate(transactionsProvider(_filter));
                        },
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.navySoft,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      tx.transactionType.toUpperCase(),
                                      style: const TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.navy,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    isBuyer ? 'with $otherName (Seller)' : 'with $otherName (Buyer)',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    tx.status.replaceAll('_', ' ').toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      color: tx.status == 'cancelled'
                                          ? AppColors.error
                                          : AppColors.emeraldDark,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                d.listing.title,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  if (tx.agreedPrice != null)
                                    Text(
                                      AppFormatters.formatInr(tx.agreedPrice),
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.navy,
                                      ),
                                    ),
                                  const Spacer(),
                                  if (d.rentalRecord != null)
                                    Text(
                                      'Return by ${AppFormatters.shortDate(d.rentalRecord!.expectedReturnDate)}',
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        color: AppColors.warning,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    )
                                  else
                                    Text(
                                      AppFormatters.shortDate(tx.createdAt),
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        color: AppColors.textMuted,
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
