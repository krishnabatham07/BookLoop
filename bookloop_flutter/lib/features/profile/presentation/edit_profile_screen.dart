import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../app/client_provider.dart';
import '../../../core/constants/book_categories.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/services/image_upload_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/verification_badge.dart';
import '../../auth/providers/auth_provider.dart';
import '../../onboarding/providers/college_provider.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _nameCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  int? _collegeId;
  String _branch = BookConstants.branches.first;
  String _year = BookConstants.academicYears.first;
  bool _notificationsEnabled = true;
  bool _saving = false;
  bool _uploading = false;

  @override
  void initState() {
    super.initState();
    final p = ref.read(authStateProvider).profile;
    if (p != null) {
      _nameCtrl.text = p.name;
      _collegeId = p.collegeId;
      if (p.branch != null && BookConstants.branches.contains(p.branch)) {
        _branch = p.branch!;
      }
      if (p.academicYear != null &&
          BookConstants.academicYears.contains(p.academicYear)) {
        _year = p.academicYear!;
      }
      _notificationsEnabled = p.notificationsEnabled;
      _notesCtrl.text = p.verificationNotes ?? '';
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _updatePhoto() async {
    final client = ref.read(clientProvider);
    final uploader = ImageUploadService(client);
    final picked = await uploader.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    setState(() => _uploading = true);
    try {
      final res = await uploader.uploadImage(file: picked, folder: 'avatars');
      final updated = await client.profile.updateProfileImage(res.publicUrl);
      ref.read(authStateProvider.notifier).setProfile(updated);
      if (mounted) _showSnack('Profile photo updated.');
    } catch (e) {
      if (mounted) _showSnack(formatErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      final updated = await ref.read(clientProvider).profile.updateProfile(
            name: _nameCtrl.text.trim(),
            collegeId: _collegeId,
            branch: _branch,
            academicYear: _year,
            notificationsEnabled: _notificationsEnabled,
          );
      ref.read(authStateProvider.notifier).setProfile(updated);
      if (mounted) _showSnack('Profile saved.');
    } catch (e) {
      if (mounted) _showSnack(formatErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _requestVerification() async {
    setState(() => _saving = true);
    try {
      final updated = await ref.read(clientProvider).profile.verifyStudent(
            studentIdNotes: _notesCtrl.text.trim().isEmpty
                ? null
                : _notesCtrl.text.trim(),
          );
      ref.read(authStateProvider.notifier).setProfile(updated);
      if (mounted) {
        _showSnack(
          updated.verificationStatus == 'verified'
              ? 'Email domain verified instantly!'
              : 'Verification request sent to campus admins.',
        );
      }
    } catch (e) {
      if (mounted) _showSnack(formatErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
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
    final profile = ref.watch(authStateProvider).profile;
    final collegesAsync = ref.watch(collegesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: GestureDetector(
                onTap: _uploading ? null : _updatePhoto,
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 44,
                      backgroundColor: AppColors.navySoft,
                      backgroundImage: profile?.profileImage != null
                          ? NetworkImage(profile!.profileImage!)
                          : null,
                      child: _uploading
                          ? const CircularProgressIndicator(strokeWidth: 2)
                          : (profile?.profileImage == null
                                ? const Icon(
                                    Icons.person_outline_rounded,
                                    size: 40,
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
            const SizedBox(height: 18),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            const SizedBox(height: 12),
            collegesAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (_, _) => const SizedBox.shrink(),
              data: (colleges) => DropdownButtonFormField<int?>(
                initialValue: colleges.any((c) => c.id == _collegeId)
                    ? _collegeId
                    : null,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'College'),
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
            DropdownButtonFormField<String>(
              initialValue: _branch,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Branch'),
              items: BookConstants.branches
                  .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _branch = v);
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _year,
              decoration: const InputDecoration(labelText: 'Academic Year'),
              items: BookConstants.academicYears
                  .map((y) => DropdownMenuItem(value: y, child: Text(y)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _year = v);
              },
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Push Notifications'),
              subtitle: const Text(
                'Receive alerts for chats, offers, and rental reminders',
              ),
              value: _notificationsEnabled,
              onChanged: (v) => setState(() => _notificationsEnabled = v),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: const Text('Save Changes'),
            ),
            const Divider(height: 36),

            // Verification Section
            Row(
              children: [
                const Text(
                  'Student Verification',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
                const Spacer(),
                if (profile != null)
                  VerificationBadge(status: profile.verificationStatus),
              ],
            ),
            const SizedBox(height: 8),
            if (profile?.verificationStatus != 'verified') ...[
              TextField(
                controller: _notesCtrl,
                decoration: const InputDecoration(
                  labelText: 'Student Roll Number / Campus ID Note',
                  hintText: 'e.g., Roll No. 21CS1045 (for admin-assisted review)',
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _saving ? null : _requestVerification,
                icon: const Icon(Icons.verified_user_outlined),
                label: const Text('Verify Student Status'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
