import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/client_provider.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/error_state_widget.dart';
import '../../auth/providers/auth_provider.dart';

final transactionDetailProvider =
    FutureProvider.family<TransactionDetail, int>((ref, txId) async {
      final client = ref.watch(clientProvider);
      return client.transaction.getTransactionById(txId);
    });

class TransactionDetailScreen extends ConsumerStatefulWidget {
  final int transactionId;

  const TransactionDetailScreen({super.key, required this.transactionId});

  @override
  ConsumerState<TransactionDetailScreen> createState() =>
      _TransactionDetailScreenState();
}

class _TransactionDetailScreenState
    extends ConsumerState<TransactionDetailScreen> {
  bool _busy = false;

  Future<void> _runAction(Future<void> Function() fn, String successMsg) async {
    setState(() => _busy = true);
    try {
      await fn();
      ref.invalidate(transactionDetailProvider(widget.transactionId));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(successMsg),
            backgroundColor: AppColors.emeraldDark,
          ),
        );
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
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _showReviewDialog(TransactionDetail detail) async {
    var rating = 5;
    final commentCtrl = TextEditingController();

    final submit = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Rate Your Campus Deal'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var star = 1; star <= 5; star++)
                    IconButton(
                      icon: Icon(
                        star <= rating
                            ? Icons.star_rounded
                            : Icons.star_border_rounded,
                        color: AppColors.warning,
                        size: 34,
                      ),
                      onPressed: () => setDialogState(() => rating = star),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                controller: commentCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Comment (Optional)',
                  hintText: 'Punctual meetup and book was exactly as described!',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Submit Review'),
            ),
          ],
        ),
      ),
    );
    if (submit != true) return;

    await _runAction(
      () async {
        await ref.read(clientProvider).review.createReview(
              transactionId: detail.transaction.id!,
              rating: rating,
              comment: commentCtrl.text.trim().isEmpty
                  ? null
                  : commentCtrl.text.trim(),
            );
      },
      'Thank you! Your review has been posted.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(transactionDetailProvider(widget.transactionId));
    final myId = ref.watch(authStateProvider).profile?.id;

    return Scaffold(
      appBar: AppBar(title: const Text('Transaction Details')),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => ErrorStateWidget(
          error: err,
          onRetry: () =>
              ref.invalidate(transactionDetailProvider(widget.transactionId)),
        ),
        data: (detail) {
          final tx = detail.transaction;
          final rental = detail.rentalRecord;
          final isBuyer = tx.buyerId == myId;
          final isSeller = tx.sellerId == myId;
          final myHandoverConfirmed =
              (isBuyer && tx.buyerConfirmedHandover) ||
              (isSeller && tx.sellerConfirmedHandover);
          final isCompleted =
              tx.status == 'sold' ||
              tx.status == 'returned' ||
              tx.status == 'completed';

          final canConfirmHandover =
              (tx.status == 'reserved' || tx.status == 'accepted') &&
              !myHandoverConfirmed;
          final canConfirmReturn =
              tx.transactionType == 'rent' &&
              tx.status == 'rented' &&
              rental != null &&
              !((isBuyer && rental.buyerConfirmedReturn) ||
                  (isSeller && rental.sellerConfirmedReturn));
          final canCancel =
              tx.status == 'reserved' ||
              tx.status == 'exchange_requested' ||
              tx.status == 'negotiating' ||
              tx.status == 'accepted';

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.navy,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${tx.transactionType.toUpperCase()} • ${tx.status.replaceAll('_', ' ').toUpperCase()}',
                        style: const TextStyle(
                          color: AppColors.emeraldSoft,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        detail.listing.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'by ${detail.book.author}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                      if (tx.agreedPrice != null) ...[
                        const SizedBox(height: 10),
                        Text(
                          'Agreed Amount: ${AppFormatters.formatInr(tx.agreedPrice)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 16),
                // Participants & Meetup
                _SectionCard(
                  title: 'Campus Meetup & Handover',
                  children: [
                    _KeyVal('Buyer', detail.buyer.name),
                    _KeyVal('Seller', detail.seller.name),
                    if (tx.meetupLocation != null)
                      _KeyVal('Meetup Spot', tx.meetupLocation!),
                    if (tx.exchangeNotes != null)
                      _KeyVal('Exchange Book', tx.exchangeNotes!),
                    _KeyVal(
                      'Buyer Handover',
                      tx.buyerConfirmedHandover ? 'Confirmed ✓' : 'Pending',
                    ),
                    _KeyVal(
                      'Seller Handover',
                      tx.sellerConfirmedHandover ? 'Confirmed ✓' : 'Pending',
                    ),
                  ],
                ),

                if (rental != null) ...[
                  const SizedBox(height: 14),
                  _SectionCard(
                    title: 'Rental Schedule & Deposit',
                    children: [
                      _KeyVal('Rental Status', rental.status.toUpperCase()),
                      _KeyVal(
                        'Start Date',
                        AppFormatters.shortDate(rental.startDate),
                      ),
                      _KeyVal(
                        'Expected Return',
                        AppFormatters.shortDate(rental.expectedReturnDate),
                      ),
                      if (rental.actualReturnDate != null)
                        _KeyVal(
                          'Returned On',
                          AppFormatters.shortDate(rental.actualReturnDate!),
                        ),
                      _KeyVal(
                        'Rental Fee',
                        AppFormatters.formatInr(rental.rentalRate),
                      ),
                      _KeyVal(
                        'Security Deposit',
                        AppFormatters.formatInr(rental.depositAmount),
                      ),
                      _KeyVal(
                        'Borrower Return Confirm',
                        rental.buyerConfirmedReturn ? 'Confirmed ✓' : 'Pending',
                      ),
                      _KeyVal(
                        'Owner Return Confirm',
                        rental.sellerConfirmedReturn
                            ? 'Confirmed ✓'
                            : 'Pending',
                      ),
                    ],
                  ),
                ],

                const SizedBox(height: 20),

                // Exchange acceptance button for seller
                if (tx.transactionType == 'exchange' &&
                    isSeller &&
                    (tx.status == 'exchange_requested' ||
                        tx.status == 'negotiating')) ...[
                  FilledButton(
                    onPressed: _busy
                        ? null
                        : () => _runAction(
                            () async {
                              await ref
                                  .read(clientProvider)
                                  .transaction
                                  .updateTransactionStatus(
                                    transactionId: tx.id!,
                                    newStatus: 'accepted',
                                  );
                            },
                            'Exchange accepted! Confirm handover when you swap books.',
                          ),
                    child: const Text('Accept Exchange Proposal'),
                  ),
                  const SizedBox(height: 10),
                ],

                if (canConfirmHandover) ...[
                  FilledButton.icon(
                    onPressed: _busy
                        ? null
                        : () => _runAction(
                            () async {
                              await ref
                                  .read(clientProvider)
                                  .transaction
                                  .confirmHandover(transactionId: tx.id!);
                            },
                            'Handover confirmed!',
                          ),
                    icon: const Icon(Icons.handshake_rounded),
                    label: const Text('Confirm Campus Handover'),
                  ),
                  const SizedBox(height: 10),
                ],

                if (canConfirmReturn) ...[
                  FilledButton.icon(
                    onPressed: _busy
                        ? null
                        : () => _runAction(
                            () async {
                              await ref
                                  .read(clientProvider)
                                  .rental
                                  .confirmReturn(tx.id!);
                            },
                            'Rental return confirmed!',
                          ),
                    icon: const Icon(Icons.assignment_return_rounded),
                    label: const Text('Confirm Book Return'),
                  ),
                  const SizedBox(height: 10),
                ],

                if (isCompleted && !detail.hasReviewed) ...[
                  ElevatedButton.icon(
                    onPressed: _busy ? null : () => _showReviewDialog(detail),
                    icon: const Icon(Icons.star_outline_rounded),
                    label: const Text('Leave a Student Review'),
                  ),
                  const SizedBox(height: 10),
                ],

                if (canCancel)
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                    ),
                    onPressed: _busy
                        ? null
                        : () => _runAction(
                            () async {
                              await ref
                                  .read(clientProvider)
                                  .transaction
                                  .updateTransactionStatus(
                                    transactionId: tx.id!,
                                    newStatus: 'cancelled',
                                  );
                            },
                            'Transaction cancelled and book re-opened.',
                          ),
                    child: const Text('Cancel Transaction'),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SectionCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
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
          Text(
            title,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}

class _KeyVal extends StatelessWidget {
  final String label;
  final String value;
  const _KeyVal(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
