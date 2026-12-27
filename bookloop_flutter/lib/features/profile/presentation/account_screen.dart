import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/verification_badge.dart';
import '../../auth/providers/auth_provider.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authStateProvider);
    final profile = auth.profile;

    return Scaffold(
      appBar: AppBar(title: const Text('My Account')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (profile != null)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: AppColors.navySoft,
                    backgroundImage: profile.profileImage != null &&
                            profile.profileImage!.isNotEmpty
                        ? CachedNetworkImageProvider(profile.profileImage!)
                        : null,
                    child: profile.profileImage == null ||
                            profile.profileImage!.isEmpty
                        ? Text(
                            profile.name.isNotEmpty
                                ? profile.name[0].toUpperCase()
                                : 'S',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navy,
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navy,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          profile.email,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        if (profile.branch != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            '${profile.branch} • ${profile.academicYear ?? ""}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                        const SizedBox(height: 8),
                        VerificationBadge(status: profile.verificationStatus),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 16),

          _MenuTile(
            icon: Icons.library_books_outlined,
            title: 'My Published Ads',
            subtitle: 'Manage your books listed for sale, rent, or exchange',
            onTap: () => context.push('/my-listings'),
          ),
          _MenuTile(
            icon: Icons.local_offer_outlined,
            title: 'Offers & Negotiations',
            subtitle: 'Accept, decline, or track sent price/exchange offers',
            onTap: () => context.push('/offers'),
          ),
          _MenuTile(
            icon: Icons.handshake_outlined,
            title: 'Transactions & Rentals',
            subtitle: 'Confirm handovers, track rental returns, leave reviews',
            onTap: () => context.push('/transactions'),
          ),
          _MenuTile(
            icon: Icons.notifications_none_rounded,
            title: 'Notifications',
            subtitle: 'Messages, offer updates, and campus alerts',
            onTap: () => context.push('/notifications'),
          ),
          _MenuTile(
            icon: Icons.edit_outlined,
            title: 'Edit Profile & Verification',
            subtitle: 'Update campus details, photo, or student verification',
            onTap: () => context.push('/edit-profile'),
          ),
          if (auth.isAdmin)
            _MenuTile(
              icon: Icons.admin_panel_settings_outlined,
              title: 'Campus Admin & Moderation',
              subtitle: 'Review reports, approve students, manage colleges',
              tint: AppColors.emeraldDark,
              onTap: () => context.push('/admin'),
            ),

          const SizedBox(height: 16),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.error,
              side: const BorderSide(color: AppColors.error),
            ),
            onPressed: () async {
              await ref.read(authStateProvider.notifier).signOut();
            },
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color tint;
  final VoidCallback onTap;

  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.tint = AppColors.navy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: tint.withValues(alpha: 0.1),
          child: Icon(icon, color: tint, size: 22),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14.5,
            color: AppColors.textPrimary,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: AppColors.textMuted,
        ),
      ),
    );
  }
}
