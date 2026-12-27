import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../app/client_provider.dart';
import '../../../core/constants/book_categories.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/image_upload_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../auth/providers/auth_provider.dart';
import '../../home/providers/home_provider.dart';
import '../../onboarding/providers/college_provider.dart';
import '../providers/listing_provider.dart';

class _PhotoSlot {
  final XFile file;
  double progress = 0;
  String? publicUrl;
  String? storagePath;
  String? error;

  _PhotoSlot({required this.file});

  bool get isUploaded => publicUrl != null && error == null;
}

/// Polished 4-step textbook listing wizard supporting Sell, Rent, Exchange,
/// and Sell-or-Exchange with ISBN scanning and compressed photo uploads.
class SellBookScreen extends ConsumerStatefulWidget {
  const SellBookScreen({super.key});

  @override
  ConsumerState<SellBookScreen> createState() => _SellBookScreenState();
}

class _SellBookScreenState extends ConsumerState<SellBookScreen> {
  int _step = 0;

  // Step 1: Book Info
  final _titleCtrl = TextEditingController();
  final _authorCtrl = TextEditingController();
  final _isbnCtrl = TextEditingController();
  final _editionCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  String _category = BookConstants.categories.first.key;
  String? _branch;
  int? _semester;
  int? _collegeId;

  // Step 2: Condition & Description
  String _condition = 'good';
  final _descCtrl = TextEditingController();

  // Step 3: Transaction Type & Pricing
  String _transactionType = 'sell';
  final _originalPriceCtrl = TextEditingController();
  final _askingPriceCtrl = TextEditingController();
  bool _isNegotiable = true;
  final _rentalRateCtrl = TextEditingController();
  final _rentalDaysCtrl = TextEditingController(text: '30');
  final _depositCtrl = TextEditingController();
  final _returnCondCtrl = TextEditingController();
  final _exchangeBooksCtrl = TextEditingController();
  final _exchangeCategoriesCtrl = TextEditingController();
  final _cashAdjCtrl = TextEditingController();

  // Step 4: Photos
  final List<_PhotoSlot> _photos = [];
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final profile = ref.read(authStateProvider).profile;
      final selectedCollege = ref.read(selectedCollegeProvider);
      setState(() {
        _collegeId = profile?.collegeId ?? selectedCollege?.id;
        _branch = profile?.branch;
      });
    });
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _authorCtrl.dispose();
    _isbnCtrl.dispose();
    _editionCtrl.dispose();
    _subjectCtrl.dispose();
    _descCtrl.dispose();
    _originalPriceCtrl.dispose();
    _askingPriceCtrl.dispose();
    _rentalRateCtrl.dispose();
    _rentalDaysCtrl.dispose();
    _depositCtrl.dispose();
    _returnCondCtrl.dispose();
    _exchangeBooksCtrl.dispose();
    _exchangeCategoriesCtrl.dispose();
    _cashAdjCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickAndUploadPhotos({required ImageSource source}) async {
    if (_photos.length >= 6) {
      _showSnack('Maximum 6 photos per listing.', isError: true);
      return;
    }
    final uploader = ImageUploadService(ref.read(clientProvider));
    final List<XFile> picked;
    if (source == ImageSource.gallery) {
      picked = await uploader.pickMultipleImages(limit: 6 - _photos.length);
    } else {
      final one = await uploader.pickImage(source: ImageSource.camera);
      picked = one != null ? [one] : [];
    }
    if (picked.isEmpty) return;

    final startIdx = _photos.length;
    setState(() {
      for (final f in picked) {
        _photos.add(_PhotoSlot(file: f));
      }
    });

    for (var i = startIdx; i < _photos.length; i++) {
      await _uploadSingleSlot(i);
    }
  }

  Future<void> _uploadSingleSlot(int index) async {
    if (index < 0 || index >= _photos.length) return;
    final slot = _photos[index];
    setState(() {
      slot.error = null;
      slot.progress = 0.05;
    });
    final uploader = ImageUploadService(ref.read(clientProvider));
    try {
      final result = await uploader.uploadImage(
        file: slot.file,
        folder: 'listings',
        onProgress: (p) {
          if (mounted) setState(() => slot.progress = p);
        },
      );
      if (mounted) {
        setState(() {
          slot.publicUrl = result.publicUrl;
          slot.storagePath = result.storagePath;
          slot.progress = 1.0;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          slot.error = formatErrorMessage(e);
          slot.progress = 0;
        });
      }
    }
  }

  bool _validateStep(int step) {
    if (step == 0) {
      if (_titleCtrl.text.trim().isEmpty) {
        _showSnack('Enter the book title.', isError: true);
        return false;
      }
      if (_authorCtrl.text.trim().isEmpty) {
        _showSnack('Enter the author name.', isError: true);
        return false;
      }
      if (!AppFormatters.isValidIsbn(_isbnCtrl.text.trim())) {
        _showSnack('ISBN must be 10 or 13 digits (or leave blank).', isError: true);
        return false;
      }
      if (_collegeId == null) {
        _showSnack('Select a college for this listing.', isError: true);
        return false;
      }
      return true;
    }

    if (step == 1) {
      if (_descCtrl.text.trim().length < 10) {
        _showSnack(
          'Please write at least a brief 10-character description about markings, highlights, or pages.',
          isError: true,
        );
        return false;
      }
      return true;
    }

    if (step == 2) {
      if (_transactionType == 'sell' || _transactionType == 'sell_or_exchange') {
        final price = double.tryParse(_askingPriceCtrl.text.trim());
        if (price == null || price <= 0) {
          _showSnack('Enter a valid asking price in ₹.', isError: true);
          return false;
        }
      }
      if (_transactionType == 'rent') {
        final rate = double.tryParse(_rentalRateCtrl.text.trim());
        final days = int.tryParse(_rentalDaysCtrl.text.trim());
        if (rate == null || rate <= 0) {
          _showSnack('Enter a valid rental rate in ₹.', isError: true);
          return false;
        }
        if (days == null || days < 1 || days > 365) {
          _showSnack('Enter rental duration between 1 and 365 days.', isError: true);
          return false;
        }
      }
      if (_transactionType == 'exchange' &&
          _exchangeBooksCtrl.text.trim().isEmpty) {
        _showSnack(
          'Describe the preferred book(s) you would like in exchange.',
          isError: true,
        );
        return false;
      }
      return true;
    }

    if (step == 3) {
      final pendingUploads = _photos.any((p) => !p.isUploaded && p.error == null);
      if (pendingUploads) {
        _showSnack('Please wait for photos to finish uploading.', isError: true);
        return false;
      }
      final failedUploads = _photos.any((p) => p.error != null);
      if (failedUploads) {
        _showSnack('Retry or remove failed photo uploads first.', isError: true);
        return false;
      }
      return true;
    }

    return true;
  }

  Future<void> _publishListing() async {
    if (!_validateStep(3)) return;
    setState(() => _submitting = true);
    try {
      final client = ref.read(clientProvider);
      final input = ListingInput(
        title: _titleCtrl.text.trim(),
        author: _authorCtrl.text.trim(),
        isbn: _isbnCtrl.text.trim().isEmpty ? null : _isbnCtrl.text.trim(),
        edition: _editionCtrl.text.trim().isEmpty
            ? null
            : _editionCtrl.text.trim(),
        category: _category,
        subject: _subjectCtrl.text.trim().isEmpty
            ? null
            : _subjectCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        transactionType: _transactionType,
        condition: _condition,
        originalPrice: double.tryParse(_originalPriceCtrl.text.trim()),
        askingPrice: double.tryParse(_askingPriceCtrl.text.trim()),
        isNegotiable: _isNegotiable,
        rentalRate: double.tryParse(_rentalRateCtrl.text.trim()),
        rentalDurationDays: int.tryParse(_rentalDaysCtrl.text.trim()),
        securityDeposit: double.tryParse(_depositCtrl.text.trim()),
        returnConditions: _returnCondCtrl.text.trim().isEmpty
            ? null
            : _returnCondCtrl.text.trim(),
        exchangePreferredBooks: _exchangeBooksCtrl.text.trim().isEmpty
            ? null
            : _exchangeBooksCtrl.text.trim(),
        exchangePreferredCategories: _exchangeCategoriesCtrl.text.trim().isEmpty
            ? null
            : _exchangeCategoriesCtrl.text.trim(),
        exchangeCashAdjustment: double.tryParse(_cashAdjCtrl.text.trim()),
        collegeId: _collegeId!,
        branch: _branch,
        semester: _semester,
        imageUrls: _photos
            .where((p) => p.publicUrl != null)
            .map((p) => p.publicUrl!)
            .toList(),
        storagePaths: _photos
            .where((p) => p.storagePath != null)
            .map((p) => p.storagePath!)
            .toList(),
      );

      final created = await client.listing.createListing(input);
      // Fetch persisted listing list & refresh feeds so UI reflects real DB state.
      ref.invalidate(myListingsProvider);
      await ref.read(homeFeedProvider.notifier).refresh();

      _resetForm();
      if (mounted) {
        _showSnack('Book published! "${created.listing.title}" is now live.');
        context.push('/my-listings');
      }
    } catch (e) {
      if (mounted) _showSnack(formatErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  void _resetForm() {
    setState(() {
      _step = 0;
      _titleCtrl.clear();
      _authorCtrl.clear();
      _isbnCtrl.clear();
      _editionCtrl.clear();
      _subjectCtrl.clear();
      _descCtrl.clear();
      _originalPriceCtrl.clear();
      _askingPriceCtrl.clear();
      _rentalRateCtrl.clear();
      _depositCtrl.clear();
      _returnCondCtrl.clear();
      _exchangeBooksCtrl.clear();
      _exchangeCategoriesCtrl.clear();
      _cashAdjCtrl.clear();
      _photos.clear();
    });
  }

  void _showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? AppColors.error : AppColors.emeraldDark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final collegesAsync = ref.watch(collegesProvider);
    const stepLabels = ['Book Info', 'Condition', 'Pricing', 'Photos'];

    return Scaffold(
      appBar: AppBar(title: const Text('Post a Textbook')),
      body: Column(
        children: [
          // Step Progress Header
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
            child: Row(
              children: [
                for (var i = 0; i < stepLabels.length; i++) ...[
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          height: 4,
                          decoration: BoxDecoration(
                            color: i <= _step
                                ? AppColors.emerald
                                : AppColors.border,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          stepLabels[i],
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: i == _step
                                ? FontWeight.w800
                                : FontWeight.w500,
                            color: i <= _step
                                ? AppColors.navy
                                : AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (i < stepLabels.length - 1) const SizedBox(width: 6),
                ],
              ],
            ),
          ),
          const Divider(height: 1),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: switch (_step) {
                0 => _buildStepBookInfo(collegesAsync),
                1 => _buildStepCondition(),
                2 => _buildStepPricing(),
                _ => _buildStepPhotos(),
              },
            ),
          ),

          SafeArea(
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  if (_step > 0) ...[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _submitting
                            ? null
                            : () => setState(() => _step--),
                        child: const Text('Back'),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: _submitting
                          ? null
                          : () {
                              if (_step < 3) {
                                if (_validateStep(_step)) {
                                  setState(() => _step++);
                                }
                              } else {
                                _publishListing();
                              }
                            },
                      child: _submitting
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(_step < 3 ? 'Continue' : 'Publish Listing'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepBookInfo(AsyncValue<List<College>> collegesAsync) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _titleCtrl,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Book Title *',
            hintText: 'e.g., Introduction to Algorithms (CLRS)',
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _authorCtrl,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Author(s) *',
            hintText: 'e.g., Thomas H. Cormen',
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _isbnCtrl,
                decoration: const InputDecoration(
                  labelText: 'ISBN (Optional)',
                  hintText: '9780262046305',
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              height: 52,
              child: OutlinedButton.icon(
                onPressed: () async {
                  final scanned = await context.push<String>('/scan-isbn');
                  if (scanned != null && scanned.isNotEmpty) {
                    setState(() => _isbnCtrl.text = scanned);
                  }
                },
                icon: const Icon(Icons.qr_code_scanner_rounded, size: 18),
                label: const Text('Scan'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _editionCtrl,
                decoration: const InputDecoration(
                  labelText: 'Edition',
                  hintText: 'e.g., 4th Edition',
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _subjectCtrl,
                decoration: const InputDecoration(
                  labelText: 'Subject',
                  hintText: 'e.g., Data Structures',
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: _category,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'Category *'),
          items: BookConstants.categories
              .map((c) => DropdownMenuItem(value: c.key, child: Text(c.label)))
              .toList(),
          onChanged: (v) {
            if (v != null) setState(() => _category = v);
          },
        ),
        const SizedBox(height: 12),
        collegesAsync.when(
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => Text(formatErrorMessage(e)),
          data: (colleges) => DropdownButtonFormField<int?>(
            initialValue: colleges.any((c) => c.id == _collegeId)
                ? _collegeId
                : (colleges.isNotEmpty ? colleges.first.id : null),
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'College / Campus *'),
            items: colleges
                .map(
                  (c) => DropdownMenuItem(
                    value: c.id,
                    child: Text(c.name, overflow: TextOverflow.ellipsis),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _collegeId = v),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String?>(
          initialValue: BookConstants.branches.contains(_branch)
              ? _branch
              : null,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'Branch (Optional)'),
          items: [
            const DropdownMenuItem(value: null, child: Text('Any Branch')),
            for (final b in BookConstants.branches)
              DropdownMenuItem(value: b, child: Text(b)),
          ],
          onChanged: (v) => setState(() => _branch = v),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<int?>(
          initialValue: _semester,
          decoration: const InputDecoration(labelText: 'Semester (Optional)'),
          items: [
            const DropdownMenuItem(value: null, child: Text('Not Specific')),
            for (final s in BookConstants.semesters)
              DropdownMenuItem(value: s, child: Text('Semester $s')),
          ],
          onChanged: (v) => setState(() => _semester = v),
        ),
      ],
    );
  }

  Widget _buildStepCondition() {
    const descriptions = {
      'like_new': 'Crisp pages, almost no markings or cover wear.',
      'good': 'Clean & readable, light pencil notes or minor creases.',
      'fair': 'Visible highlights/notes, all pages intact.',
      'heavily_used': 'Heavy wear or annotations, budget-friendly study copy.',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Select Book Condition',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(height: 10),
        for (final c in BookConstants.conditions) ...[
          InkWell(
            onTap: () => setState(() => _condition = c),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(14),
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: _condition == c ? AppColors.navySoft : AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _condition == c ? AppColors.navy : AppColors.border,
                  width: _condition == c ? 1.6 : 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    _condition == c
                        ? Icons.radio_button_checked_rounded
                        : Icons.radio_button_off_rounded,
                    color: _condition == c
                        ? AppColors.navy
                        : AppColors.textMuted,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          BookConstants.conditionLabel(c),
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          descriptions[c] ?? '',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 8),
        TextField(
          controller: _descCtrl,
          maxLines: 5,
          decoration: const InputDecoration(
            labelText: 'Book Description *',
            hintText:
                'Mention binding condition, exam highlights, included solution manual, or preferred campus meetup location...',
            alignLabelWithHint: true,
          ),
        ),
      ],
    );
  }

  Widget _buildStepPricing() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'How do you want to list this book?',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final type in BookConstants.transactionTypes)
              ChoiceChip(
                label: Text(BookConstants.transactionTypeLabel(type)),
                selected: _transactionType == type,
                onSelected: (_) => setState(() => _transactionType = type),
              ),
          ],
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _originalPriceCtrl,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Original MRP (₹, Optional)',
            hintText: 'e.g., 950',
          ),
        ),
        const SizedBox(height: 12),

        if (_transactionType == 'sell' ||
            _transactionType == 'sell_or_exchange') ...[
          TextField(
            controller: _askingPriceCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Asking Price (₹) *',
              hintText: 'e.g., 450',
            ),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Price is negotiable'),
            value: _isNegotiable,
            onChanged: (v) => setState(() => _isNegotiable = v),
          ),
        ],

        if (_transactionType == 'rent') ...[
          TextField(
            controller: _rentalRateCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Rental Rate (₹) *',
              hintText: 'e.g., 120',
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _rentalDaysCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Duration (Days) *',
                    hintText: '30',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _depositCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Security Deposit (₹)',
                    hintText: '300',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _returnCondCtrl,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Return Conditions (Optional)',
              hintText: 'Return without ink markings before semester exams end',
            ),
          ),
        ],

        if (_transactionType == 'exchange' ||
            _transactionType == 'sell_or_exchange') ...[
          const SizedBox(height: 12),
          TextField(
            controller: _exchangeBooksCtrl,
            maxLines: 2,
            decoration: InputDecoration(
              labelText: _transactionType == 'exchange'
                  ? 'Preferred Books for Exchange *'
                  : 'Preferred Books for Exchange (Optional)',
              hintText: 'e.g., Computer Networks by Tanenbaum or DBMS by Korth',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _exchangeCategoriesCtrl,
            decoration: const InputDecoration(
              labelText: 'Preferred Categories (Optional)',
              hintText: 'e.g., Computer Science, Competitive Exams',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _cashAdjCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Optional Cash Adjustment (₹)',
              hintText: 'e.g., 100',
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStepPhotos() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Add Book Photographs',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Photos are automatically compressed before upload. First photo becomes your cover image.',
          style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () =>
                    _pickAndUploadPhotos(source: ImageSource.gallery),
                icon: const Icon(Icons.photo_library_outlined),
                label: const Text('Gallery'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () =>
                    _pickAndUploadPhotos(source: ImageSource.camera),
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text('Camera'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_photos.isEmpty)
          Container(
            height: 170,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.add_photo_alternate_outlined,
                    size: 42,
                    color: AppColors.textMuted,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add front cover, back cover & inner page photos',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                  ),
                ],
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _photos.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.95,
            ),
            itemBuilder: (_, idx) {
              final slot = _photos[idx];
              return Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: slot.error != null
                        ? AppColors.error
                        : AppColors.border,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (slot.publicUrl != null)
                      Image.network(slot.publicUrl!, fit: BoxFit.cover)
                    else
                      Container(
                        color: AppColors.surfaceAlt,
                        child: const Icon(
                          Icons.image_outlined,
                          size: 36,
                          color: AppColors.textMuted,
                        ),
                      ),
                    if (!slot.isUploaded && slot.error == null)
                      Container(
                        color: Colors.black45,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            LinearProgressIndicator(
                              value: slot.progress,
                              color: AppColors.emerald,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Uploading ${(slot.progress * 100).round()}%',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (slot.error != null)
                      Container(
                        color: Colors.black54,
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.error_outline,
                              color: Colors.white,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              slot.error!,
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10.5,
                              ),
                            ),
                            TextButton(
                              onPressed: () => _uploadSingleSlot(idx),
                              child: const Text(
                                'Retry',
                                style: TextStyle(color: AppColors.emeraldSoft),
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (idx == 0)
                      Positioned(
                        top: 6,
                        left: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.navy,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'COVER',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.black54,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          icon: const Icon(
                            Icons.close_rounded,
                            size: 16,
                            color: Colors.white,
                          ),
                          onPressed: () => setState(() => _photos.removeAt(idx)),
                        ),
                      ),
                    ),
                    if (idx > 0)
                      Positioned(
                        bottom: 4,
                        left: 4,
                        child: CircleAvatar(
                          radius: 14,
                          backgroundColor: Colors.black54,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(
                              Icons.arrow_back_rounded,
                              size: 15,
                              color: Colors.white,
                            ),
                            tooltip: 'Move earlier',
                            onPressed: () {
                              setState(() {
                                final item = _photos.removeAt(idx);
                                _photos.insert(idx - 1, item);
                              });
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }
}
