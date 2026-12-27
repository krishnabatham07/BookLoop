import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/client_provider.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../core/widgets/error_state_widget.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../../auth/providers/auth_provider.dart';

final offersListProvider = FutureProvider.family<List<OfferDetail>, String?>((
  ref,
  roleFilter,
) async {
  final client = ref.watch(clientProvider);
  return client.offer.getOffers(roleFilter: roleFilter);
});

class OffersScreen extends ConsumerStatefulWidget {
  const OffersScreen({super.key});

  @override
  ConsumerState<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends ConsumerState<OffersScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  Future<void> _respond(OfferDetail detail, String action) async {
    try {
      await ref.read(clientProvider).offer.respondToOffer(
            offerId: detail.offer.id!,
            action: action,
          );
      ref.invalidate(offersListProvider('received'));
      ref.invalidate(offersListProvider('sent'));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              action == 'accept'
                  ? 'Offer accepted! Transaction created.'
                  : action == 'reject'
                  ? 'Offer declined.'
                  : 'Offer withdrawn.',
            ),
            backgroundColor:
                action == 'accept' ? AppColors.emeraldDark : AppColors.navy,
          ),
        );
        if (action == 'accept') {
          context.push('/transactions');
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(formatErrorMessage(e)),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Offers & Negotiations'),
        bottom: TabBar(
          controller: _tabCtrl,
          labelColor: AppColors.navy,
          indicatorColor: AppColors.emerald,
          tabs: const [
            Tab(text: 'Received'),
            Tab(text: 'Sent'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          _OffersTab(roleFilter: 'received', onRespond: _respond),
          _OffersTab(roleFilter: 'sent', onRespond: _respond),
        ],
      ),
    );
  }
}

class _OffersTab extends ConsumerWidget {
  final String roleFilter;
  final Future<void> Function(OfferDetail, String) onRespond;

  const _OffersTab({required this.roleFilter, required this.onRespond});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(offersListProvider(roleFilter));
    final myId = ref.watch(authStateProvider).profile?.id;

    return RefreshIndicator(
      onRefresh: () async => ref.invalidate(offersListProvider(roleFilter)),
      child: async.when(
        loading: () => const ListSkeleton(),
        error: (err, _) => ErrorStateWidget(
          error: err,
          onRetry: () => ref.invalidate(offersListProvider(roleFilter)),
        ),
        data: (items) {
          if (items.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.local_offer_outlined,
              title: roleFilter == 'received'
                  ? 'No Incoming Offers Yet'
                  : 'No Offers Sent Yet',
              message: roleFilter == 'received'
                  ? 'Offers from fellow students on your textbook ads will appear here.'
                  : 'Make an offer, rental request, or exchange proposal on any book listing.',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(14),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (_, idx) {
              final d = items[idx];
              final o = d.offer;
              final isSeller = o.sellerId == myId;
              final isPending = o.status == 'pending';

              return Container(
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
                        Expanded(
                          child: Text(
                            d.listing.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                              color: AppColors.navy,
                            ),
                          ),
                        ),
                        _StatusPill(status: o.status),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isSeller
                          ? 'From: ${d.buyer.name}'
                          : 'To: ${d.seller.name}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (o.offerType == 'exchange')
                      Text(
                        'Exchange Proposal: ${o.proposedExchangeBook ?? "-"}'
                        '${o.proposedPrice != null ? " (+ ${AppFormatters.formatInr(o.proposedPrice)})" : ""}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.purple,
                        ),
                      )
                    else
                      Text(
                        '${o.offerType.toUpperCase()} Offer: ${AppFormatters.formatInr(o.proposedPrice)}'
                        '${o.rentalDays != null ? " for ${o.rentalDays} days" : ""}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: AppColors.emeraldDark,
                        ),
                      ),
                    if (o.message != null && o.message!.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        '"${o.message}"',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontStyle: FontStyle.italic,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Text(
                      AppFormatters.relativeTime(o.createdAt),
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textMuted,
                      ),
                    ),
                    if (isPending) ...[
                      const SizedBox(height: 12),
                      if (isSeller)
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => onRespond(d, 'reject'),
                                child: const Text('Decline'),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: FilledButton(
                                onPressed: () => onRespond(d, 'accept'),
                                child: const Text('Accept Offer'),
                              ),
                            ),
                          ],
                        )
                      else
                        OutlinedButton(
                          onPressed: () => onRespond(d, 'withdraw'),
                          child: const Text('Withdraw Offer'),
                        ),
                    ],
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String status;
  const _StatusPill({required this.status});

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg) = switch (status) {
      'accepted' => (AppColors.emeraldSoft, AppColors.emeraldDark),
      'pending' => (AppColors.warningSoft, AppColors.warning),
      'rejected' || 'withdrawn' || 'expired' => (
        AppColors.errorSoft,
        AppColors.error,
      ),
      _ => (AppColors.surfaceAlt, AppColors.textSecondary),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(color: fg, fontSize: 10, fontWeight: FontWeight.w800),
      ),
    );
  }
}
