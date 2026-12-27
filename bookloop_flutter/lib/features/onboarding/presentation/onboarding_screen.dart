import 'package:bookloop_client/bookloop_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../app/client_provider.dart';
import '../../../core/constants/book_categories.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/image_upload_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/bookloop_logo.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/college_provider.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _collegeSearchCtrl = TextEditingController();

  College? _selectedCollege;
  String _selectedBranch = BookConstants.branches.first;
  String _selectedYear = BookConstants.academicYears.first;
  String? _uploadedAvatarUrl;
  bool _uploadingAvatar = false;
  bool _submitting = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _collegeSearchCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    final client = ref.read(clientProvider);
    final uploader = ImageUploadService(client);
    final picked = await uploader.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    setState(() => _uploadingAvatar = true);
    try {
      final result = await uploader.uploadImage(
        file: picked,
        folder: 'avatars',
      );
      if (mounted) {
        setState(() => _uploadedAvatarUrl = result.publicUrl);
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
      if (mounted) setState(() => _uploadingAvatar = false);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCollege?.id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select your college.'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() => _submitting = true);
    try {
      final client = ref.read(clientProvider);
      final profile = await client.auth.completeOnboarding(
        name: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        collegeId: _selectedCollege!.id!,
        branch: _selectedBranch,
        academicYear: _selectedYear,
        profileImage: _uploadedAvatarUrl,
      );
      ref.read(authStateProvider.notifier).setProfile(profile);
      await ref
          .read(selectedCollegeProvider.notifier)
          .selectCollege(_selectedCollege);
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
      if (mounted) setState(() => _submitting = false);
    }
  }

  bool get _willAutoVerify {
    final domain = _selectedCollege?.emailDomain?.trim().toLowerCase();
    final email = _emailCtrl.text.trim().toLowerCase();
    if (domain == null || domain.isEmpty || !email.contains('@')) return false;
    final emailDomain = email.split('@').last;
    return emailDomain == domain || emailDomain.endsWith('.$domain');
  }

  @override
  Widget build(BuildContext context) {
    final collegesAsync = ref.watch(collegesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const BookLoopLogo(iconSize: 22, fontSize: 18),
        actions: [
          TextButton(
            onPressed: () => ref.read(authStateProvider.notifier).signOut(),
            child: const Text('Sign Out'),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Complete Your Student Profile',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Tell us about your campus so we can show textbooks from your college first.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                // Optional Profile Photo
                Center(
                  child: GestureDetector(
                    onTap: _uploadingAvatar ? null : _pickAvatar,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 42,
                          backgroundColor: AppColors.navySoft,
                          backgroundImage: _uploadedAvatarUrl != null
                              ? NetworkImage(_uploadedAvatarUrl!)
                              : null,
                          child: _uploadingAvatar
                              ? const CircularProgressIndicator(strokeWidth: 2)
                              : (_uploadedAvatarUrl == null
                                    ? const Icon(
                                        Icons.person_outline_rounded,
                                        size: 38,
                                        color: AppColors.navy,
                                      )
                                    : null),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: AppColors.emerald,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.camera_alt_rounded,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _nameCtrl,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Full Name *',
                    hintText: 'e.g., Aarav Sharma',
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().length < 2) ? 'Enter your name' : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Student Email *',
                    hintText: 'e.g., aarav@nitt.edu',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: (v) {
                    if (v == null || !v.contains('@') || !v.contains('.')) {
                      return 'Enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                collegesAsync.when(
                  loading: () => const LinearProgressIndicator(),
                  error: (err, _) => Text(
                    'Failed to load colleges: ${formatErrorMessage(err)}',
                    style: const TextStyle(color: AppColors.error),
                  ),
                  data: (colleges) {
                    if (_selectedCollege == null && colleges.isNotEmpty) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (mounted && _selectedCollege == null) {
                          setState(() => _selectedCollege = colleges.first);
                        }
                      });
                    }
                    return DropdownButtonFormField<College>(
                      initialValue: _selectedCollege,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'College / University *',
                        prefixIcon: Icon(Icons.school_outlined),
                      ),
                      items: colleges
                          .map(
                            (c) => DropdownMenuItem(
                              value: c,
                              child: Text(
                                '${c.name} (${c.city})',
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _selectedCollege = v),
                    );
                  },
                ),
                if (_selectedCollege != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _willAutoVerify
                          ? AppColors.emeraldSoft
                          : AppColors.warningSoft,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _willAutoVerify
                              ? Icons.verified_rounded
                              : Icons.admin_panel_settings_outlined,
                          size: 18,
                          color: _willAutoVerify
                              ? AppColors.emeraldDark
                              : AppColors.warning,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _willAutoVerify
                                ? 'Your college domain (@${_selectedCollege!.emailDomain}) qualifies for instant student verification!'
                                : _selectedCollege!.emailDomain != null
                                ? 'Use @${_selectedCollege!.emailDomain} for instant verification, or continue for admin-assisted verification.'
                                : 'This campus uses admin-assisted student verification.',
                            style: TextStyle(
                              fontSize: 12,
                              color: _willAutoVerify
                                  ? AppColors.emeraldDark
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: _selectedBranch,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Branch / Department *',
                    prefixIcon: Icon(Icons.engineering_outlined),
                  ),
                  items: BookConstants.branches
                      .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedBranch = v);
                  },
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: _selectedYear,
                  decoration: const InputDecoration(
                    labelText: 'Academic Year *',
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  items: BookConstants.academicYears
                      .map((y) => DropdownMenuItem(value: y, child: Text(y)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedYear = v);
                  },
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _submitting ? null : _submit,
                  child: _submitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Start Exploring Campus Books'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
