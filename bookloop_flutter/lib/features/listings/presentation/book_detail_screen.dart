import 'package:bookloop_client/bookloop_client.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/client_provider.dart';
import '../../../core/constants/book_categories.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/college_badge.dart';
import '../../../core/widgets/condition_badge.dart';
import '../../../core/widgets/error_state_widget.dart';
import '../../../core/widgets/price_label.dart';
import '../../../core/widgets/seller_info_tile.dart';
import '../../../core/widgets/transaction_type_badge.dart';
import '../../auth/providers/auth_provider.dart';
import '../../favourites/providers/favourites_provider.dart';
import '../../home/providers/home_provider.dart';
import '../providers/listing_provider.dart';

class BookDetailScreen extends ConsumerStatefulWidget {
  final int listingId;

  const BookDetailScreen({super.key, required this.listingId});

  @override
  ConsumerState<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends ConsumerState<BookDetailScreen> {
  final _pageCtrl = PageController();
  int _photoIndex = 0;
  bool _actionBusy = false;

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  Future<void> _toggleFavourite(ListingDetail detail) async {
    final client = ref.read(clientProvider);
    try {
      if (detail.isFavourite) {
        await client.favourite.removeFavourite(detail.listing.id!);
      } else {
        await client.favourite.addFavourite(detail.listing.id!);
      }
      ref.invalidate(listingDetailProvider(widget.listingId));
      ref.invalidate(favouritesProvider);
      await ref.read(homeFeedProvider.notifier).refresh();
    } catch (e) {
      if (mounted) _showSnack(formatErrorMessage(e), isError: true);
    }
  }

  Future<void> _startChat(ListingDetail detail) async {
    setState(() => _actionBusy = true);
    try {
      final client = ref.read(clientProvider);
      final conv = await client.chat.createConversation(detail.listing.id!);
      if (mounted) {
        context.push('/chat/${conv.id}');
      }
    } catch (e) {
      if (mounted) _showSnack(formatErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _actionBusy = false);
    }
  }

  Future<void> _showOfferModal(
    ListingDetail detail,
    String offerType,
  ) async {
    final priceCtrl = TextEditingController(
      text: offerType == 'rent'
          ? (detail.listing.rentalRate?.toStringAsFixed(0) ?? '')
          : (detail.listing.askingPrice?.toStringAsFixed(0) ?? ''),
    );
    final exchangeCtrl = TextEditingController();
    final daysCtrl = TextEditingController(
      text: (detail.listing.rentalDurationDays ?? 30).toString(),
    );
    final msgCtrl = TextEditingController();

    final submitted = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          20,
          20,
          MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                offerType == 'rent'
                    ? 'Request Book Rental'
                    : offerType == 'exchange'
                    ? 'Propose Book Exchange'
                    : 'Make an Offer',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                detail.listing.title,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              if (offerType == 'exchange') ...[
                TextField(
                  controller: exchangeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Book(s) You Are Offering to Exchange *',
                    hintText: 'e.g., Operating System Concepts 10th Ed (Good)',
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Optional Cash Adjustment (₹)',
                    hintText: '0',
                  ),
                ),
              ] else ...[
                TextField(
                  controller: priceCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: offerType == 'rent'
                        ? 'Rental Price Offer (₹) *'
                        : 'Your Offer Price (₹) *',
                  ),
                ),
                if (offerType == 'rent') ...[
                  const SizedBox(height: 12),
                  TextField(
                    controller: daysCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Rental Duration (Days) *',
                    ),
                  ),
                ],
              ],
              const SizedBox(height: 12),
              TextField(
                controller: msgCtrl,
                decoration: const InputDecoration(
                  labelText: 'Message / Meetup Note (Optional)',
                  hintText: 'Can meet near the central library at 4 PM',
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(
                  offerType == 'rent'
                      ? 'Send Rental Request'
                      : offerType == 'exchange'
                      ? 'Send Exchange Proposal'
                      : 'Submit Offer',
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (submitted != true || !mounted) return;
    setState(() => _actionBusy = true);
    try {
      final client = ref.read(clientProvider);
      await client.offer.createOffer(
        listingId: detail.listing.id!,
        offerType: offerType,
        proposedPrice: double.tryParse(priceCtrl.text.trim()),
        proposedExchangeBook: exchangeCtrl.text.trim().isEmpty
            ? null
            : exchangeCtrl.text.trim(),
        rentalDays: int.tryParse(daysCtrl.text.trim()),
        message: msgCtrl.text.trim().isEmpty ? null : msgCtrl.text.trim(),
      );
      if (mounted) {
        _showSnack('Your ${offerType.toUpperCase()} offer has been sent to the seller!');
      }
    } catch (e) {
      if (mounted) _showSnack(formatErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _actionBusy = false);
    }
  }

  Future<void> _reserveDirectly(
    ListingDetail detail,
    String txType,
  ) async {
    final meetupCtrl = TextEditingController();
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          txType == 'rent' ? 'Reserve for Rental' : 'Reserve Book to Buy',
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              txType == 'rent'
                  ? 'Reserve "${detail.listing.title}" at ${AppFormatters.formatInr(detail.listing.rentalRate)} (deposit: ${AppFormatters.formatInr(detail.listing.securityDeposit ?? 0)})?'
                  : 'Reserve "${detail.listing.title}" at ${AppFormatters.formatInr(detail.listing.askingPrice)}? Pay in person at campus handover.',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: meetupCtrl,
              decoration: const InputDecoration(
                labelText: 'Preferred Campus Meetup Spot',
                hintText: 'e.g., Main Library Entrance',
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
            child: const Text('Confirm Reserve'),
          ),
        ],
      ),
    );
    if (confirm != true || !mounted) return;

    setState(() => _actionBusy = true);
    try {
      final client = ref.read(clientProvider);
      final tx = await client.transaction.createTransaction(
        listingId: detail.listing.id!,
        transactionType: txType,
        meetupLocation: meetupCtrl.text.trim().isEmpty
            ? null
            : meetupCtrl.text.trim(),
      );
      ref.invalidate(listingDetailProvider(widget.listingId));
      await ref.read(homeFeedProvider.notifier).refresh();
      if (mounted) {
        _showSnack('Book reserved! Coordinate handover in Transactions.');
        context.push('/transactions/${tx.transaction.id}');
      }
    } catch (e) {
      if (mounted) _showSnack(formatErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _actionBusy = false);
    }
  }

  Future<void> _showReportDialog(ListingDetail detail) async {
    String selectedReason = BookConstants.reportReasons.first;
    final descCtrl = TextEditingController();

    final submit = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Report Listing'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: selectedReason,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Reason'),
                  items: BookConstants.reportReasons
                      .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => selectedReason = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Additional Details (Optional)',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Submit Report'),
            ),
          ],
        ),
      ),
    );
    if (submit != true || !mounted) return;

    try {
      await ref.read(clientProvider).report.reportListing(
            listingId: detail.listing.id!,
            reason: selectedReason,
            description: descCtrl.text.trim().isEmpty
                ? null
                : descCtrl.text.trim(),
          );
      if (mounted) {
        _showSnack('Report submitted for moderation review.');
      }
    } catch (e) {
      if (mounted) _showSnack(formatErrorMessage(e), isError: true);
    }
  }

  Future<void> _deleteListing(ListingDetail detail) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Listing?'),
        content: const Text(
          'This will remove your textbook listing from campus search.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirm != true || !mounted) return;
    try {
      await ref.read(clientProvider).listing.deleteListing(detail.listing.id!);
      ref.invalidate(myListingsProvider);
      await ref.read(homeFeedProvider.notifier).refresh();
      if (mounted) {
        _showSnack('Listing deleted.');
        context.pop();
      }
    } catch (e) {
      if (mounted) _showSnack(formatErrorMessage(e), isError: true);
    }
  }

  void _showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? AppColors.error : AppColors.navy,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final detailAsync = ref.watch(listingDetailProvider(widget.listingId));
    final currentUser = ref.watch(authStateProvider).profile;

    return detailAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Scaffold(
        appBar: AppBar(title: const Text('Book Details')),
        body: ErrorStateWidget(
          error: err,
          onRetry: () => ref.invalidate(listingDetailProvider(widget.listingId)),
        ),
      ),
      data: (detail) {
        final listing = detail.listing;
        final book = detail.book;
        final isOwner = currentUser?.id == listing.sellerId;
        final isAvailable = listing.status == 'available';

        return Scaffold(
          appBar: AppBar(
            title: const Text('Book Details'),
            actions: [
              IconButton(
                icon: Icon(
                  detail.isFavourite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: detail.isFavourite ? AppColors.error : AppColors.navy,
                ),
                onPressed: () => _toggleFavourite(detail),
              ),
              IconButton(
                icon: const Icon(Icons.share_outlined),
                onPressed: () {
                  Share.share(
                    'Check out "${listing.title}" by ${book.author} on BookLoop (${detail.college.name})!',
                  );
                },
              ),
              if (!isOwner)
                IconButton(
                  icon: const Icon(Icons.flag_outlined),
                  tooltip: 'Report listing',
                  onPressed: () => _showReportDialog(detail),
                ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Photo Carousel
                SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: detail.images.isEmpty
                      ? Container(
                          color: AppColors.navySoft,
                          child: const Center(
                            child: Icon(
                              Icons.menu_book_rounded,
                              size: 72,
                              color: AppColors.navyLight,
                            ),
                          ),
                        )
                      : Stack(
                          children: [
                            PageView.builder(
                              controller: _pageCtrl,
                              itemCount: detail.images.length,
                              onPageChanged: (i) =>
                                  setState(() => _photoIndex = i),
                              itemBuilder: (_, index) => CachedNetworkImage(
                                imageUrl: detail.images[index].imageUrl,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                            if (detail.images.length > 1)
                              Positioned(
                                bottom: 12,
                                right: 14,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Text(
                                    '${_photoIndex + 1} / ${detail.images.length}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          TransactionTypeBadge(
                            transactionType: listing.transactionType,
                          ),
                          ConditionBadge(condition: listing.condition),
                          if (listing.isNegotiable &&
                              listing.transactionType != 'exchange')
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceAlt,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                'Negotiable',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          if (!isAvailable)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.errorSoft,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                listing.status.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.error,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      PriceLabel(
                        transactionType: listing.transactionType,
                        askingPrice: listing.askingPrice,
                        rentalRate: listing.rentalRate,
                        originalPrice: listing.originalPrice,
                        large: true,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        listing.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'by ${book.author}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: CollegeBadge(collegeName: detail.college.name),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            AppFormatters.shortDate(listing.createdAt),
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),

                      // Rental terms card
                      if (listing.transactionType == 'rent') ...[
                        const SizedBox(height: 16),
                        _InfoCard(
                          title: 'Rental Terms',
                          rows: [
                            (
                              'Rental Rate',
                              AppFormatters.formatInr(listing.rentalRate),
                            ),
                            (
                              'Duration',
                              '${listing.rentalDurationDays ?? 30} days',
                            ),
                            (
                              'Refundable Deposit',
                              AppFormatters.formatInr(
                                listing.securityDeposit ?? 0,
                              ),
                            ),
                            if (listing.returnConditions != null)
                              ('Return Conditions', listing.returnConditions!),
                          ],
                        ),
                      ],

                      // Exchange terms card
                      if (listing.transactionType == 'exchange' ||
                          listing.transactionType == 'sell_or_exchange') ...[
                        const SizedBox(height: 16),
                        _InfoCard(
                          title: 'Exchange Preferences',
                          rows: [
                            if (listing.exchangePreferredBooks != null)
                              (
                                'Preferred Books',
                                listing.exchangePreferredBooks!,
                              ),
                            if (listing.exchangePreferredCategories != null)
                              (
                                'Preferred Categories',
                                listing.exchangePreferredCategories!,
                              ),
                            if (listing.exchangeCashAdjustment != null)
                              (
                                'Cash Adjustment',
                                AppFormatters.formatInr(
                                  listing.exchangeCashAdjustment,
                                ),
                              ),
                          ],
                        ),
                      ],

                      const SizedBox(height: 16),
                      const Text(
                        'Description',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.navy,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        listing.description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textPrimary,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 16),
                      _InfoCard(
                        title: 'Book Specifications',
                        rows: [
                          ('Category', book.category),
                          if (book.subject != null) ('Subject', book.subject!),
                          if (book.edition != null) ('Edition', book.edition!),
                          if (book.isbn != null) ('ISBN', book.isbn!),
                          if (listing.branch != null)
                            ('Branch', listing.branch!),
                          if (listing.semester != null)
                            ('Semester', 'Semester ${listing.semester}'),
                          ('Condition', BookConstants.conditionLabel(listing.condition)),
                        ],
                      ),

                      const SizedBox(height: 16),
                      const Text(
                        'Listed By',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.navy,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SellerInfoTile(
                        name: detail.seller.name,
                        avatarUrl: detail.seller.profileImage,
                        subtitle: [
                          if (detail.seller.branch != null)
                            detail.seller.branch!,
                          if (detail.seller.academicYear != null)
                            detail.seller.academicYear!,
                        ].join(' • '),
                        verificationStatus: detail.seller.verificationStatus,
                        averageRating: detail.sellerAverageRating,
                        reviewCount: detail.sellerReviewCount,
                        onTap: () =>
                            context.push('/seller/${detail.seller.id}'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: isOwner
                  ? Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => context.push('/offers'),
                            icon: const Icon(Icons.local_offer_outlined),
                            label: const Text('View Offers'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.error,
                            ),
                            onPressed: () => _deleteListing(detail),
                            icon: const Icon(Icons.delete_outline_rounded),
                            label: const Text('Delete Ad'),
                          ),
                        ),
                      ],
                    )
                  : !isAvailable
                  ? ElevatedButton(
                      onPressed: null,
                      child: Text('Listing is ${listing.status.toUpperCase()}'),
                    )
                  : Row(
                      children: [
                        OutlinedButton.icon(
                          onPressed: _actionBusy
                              ? null
                              : () => _startChat(detail),
                          icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
                          label: const Text('Chat'),
                        ),
                        const SizedBox(width: 8),
                        if (listing.transactionType == 'sell' ||
                            listing.transactionType == 'sell_or_exchange') ...[
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _actionBusy
                                  ? null
                                  : () => _showOfferModal(detail, 'buy'),
                              child: const Text('Make Offer'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton(
                              onPressed: _actionBusy
                                  ? null
                                  : () => listing.transactionType ==
                                            'sell_or_exchange'
                                        ? _showOfferModal(detail, 'exchange')
                                        : _reserveDirectly(detail, 'buy'),
                              child: Text(
                                listing.transactionType == 'sell_or_exchange'
                                    ? 'Exchange'
                                    : 'Buy Now',
                              ),
                            ),
                          ),
                        ] else if (listing.transactionType == 'rent') ...[
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _actionBusy
                                  ? null
                                  : () => _showOfferModal(detail, 'rent'),
                              child: const Text('Offer Rent'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton(
                              onPressed: _actionBusy
                                  ? null
                                  : () => _reserveDirectly(detail, 'rent'),
                              child: const Text('Request Rental'),
                            ),
                          ),
                        ] else if (listing.transactionType == 'exchange') ...[
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: _actionBusy
                                  ? null
                                  : () => _showOfferModal(detail, 'exchange'),
                              icon: const Icon(Icons.swap_horiz_rounded),
                              label: const Text('Propose Exchange'),
                            ),
                          ),
                        ],
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final List<(String, String)> rows;

  const _InfoCard({required this.title, required this.rows});

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) return const SizedBox.shrink();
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
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const Divider(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 120,
                  child: Text(
                    rows[i].$1,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    rows[i].$2,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
