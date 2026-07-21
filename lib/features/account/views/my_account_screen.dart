import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/providers/user_provider.dart';
import '../../../shared/widgets/profile_picture_bottom_sheet.dart';
import '../../../shared/widgets/settings_tile.dart';
import '../../../shared/widgets/stat_card.dart';

class MyAccountScreen extends ConsumerWidget {
  const MyAccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: const BackButton(),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.onPrimary,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _buildHeader(context, ref, user),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.base,
              AppSpacing.base,
              AppSpacing.base,
              0,
            ),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _SectionTitle(title: 'Quick Statistics'),
                  const SizedBox(height: AppSpacing.sm),
                  const _QuickStatsGrid(),
                  const SizedBox(height: AppSpacing.xl),
                  const _SectionTitle(title: 'Quick Actions'),
                  const SizedBox(height: AppSpacing.sm),
                  _QuickActionsRow(),
                  const SizedBox(height: AppSpacing.xl),
                  const _SectionTitle(title: 'Account'),
                  const SizedBox(height: AppSpacing.sm),
                  _AccountMenuSection(),
                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, WidgetRef ref, dynamic user) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.base,
        AppSpacing.base,
        AppSpacing.base,
        AppSpacing.xl,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, Color(0xFF2A5298)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: AppColors.onPrimary.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.onPrimary.withValues(alpha: 0.4),
                      width: 3,
                    ),
                  ),
                  child: user.hasProfilePicture
                      ? const Icon(
                          Icons.person_rounded,
                          size: 48,
                          color: AppColors.onPrimary,
                        )
                      : const Icon(
                          Icons.person_rounded,
                          size: 48,
                          color: AppColors.onPrimary,
                        ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () => _showProfilePictureSheet(context),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.onPrimary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.3),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.camera_alt_rounded,
                        size: 16,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.base),
            Text(
              user.name,
              style: AppTextStyles.headlineMedium.copyWith(
                color: AppColors.onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              user.email,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.onPrimary.withValues(alpha: 0.85),
              ),
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              user.phone,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.onPrimary.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: AppSpacing.xxs),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xxs,
              ),
              decoration: BoxDecoration(
                color: AppColors.onPrimary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: Text(
                'Member Since ${user.memberSince}',
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.onPrimary.withValues(alpha: 0.9),
                ),
              ),
            ),
          ],
        ),
    );
  }

  void _showProfilePictureSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const ProfilePictureBottomSheet(),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTextStyles.titleMedium.copyWith(
        color: AppColors.onSurface,
      ),
    );
  }
}

class _QuickStatsGrid extends StatelessWidget {
  const _QuickStatsGrid();

  @override
  Widget build(BuildContext context) {
    final stats = [
      (Icons.calendar_today_rounded, '12', 'Total Bookings'),
      (Icons.check_circle_rounded, '8', 'Completed Services'),
      (Icons.directions_car_rounded, '3', 'Saved Vehicles'),
      (Icons.payments_rounded, '₹8,500', 'Total Amount Spent'),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSpacing.sm,
        mainAxisSpacing: AppSpacing.sm,
        childAspectRatio: 1.3,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final (icon, value, label) = stats[index];
        return StatCard(icon: icon, value: value, label: label);
      },
    );
  }
}

class _QuickActionsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final actions = [
      (Icons.edit_rounded, 'Edit Profile', '/personal-information'),
      (Icons.directions_car_rounded, 'My Vehicles', '/my-vehicles'),
      (Icons.location_on_outlined, 'Saved Addresses', '/saved-addresses'),
      (Icons.payment_rounded, 'Payment Methods', '/payment-methods'),
    ];

    return SizedBox(
      height: 90,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: actions.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final (icon, label, route) = actions[index];
          return GestureDetector(
            onTap: () => context.push(route),
            child: SizedBox(
              width: 80,
              child: Column(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.primaryContainer,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Icon(icon, color: AppColors.primary, size: 24),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    label,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.onSurface,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AccountMenuSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final menuItems = [
      (Icons.person_outline_rounded, 'Personal Information', '/personal-information'),
      (Icons.directions_car_rounded, 'My Vehicles', '/my-vehicles'),
      (Icons.location_on_outlined, 'Saved Addresses', '/saved-addresses'),
      (Icons.payment_rounded, 'Payment Methods', '/payment-methods'),
      (Icons.notifications_outlined, 'Notifications', '/notifications'),
      (Icons.security_rounded, 'Privacy & Security', '/privacy-security'),
      (Icons.help_outline_rounded, 'Help & Support', '/help-support'),
      (Icons.info_outline_rounded, 'About Mechoncall', '/about'),
      (Icons.settings_outlined, 'App Settings', '/app-settings'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          for (int i = 0; i < menuItems.length; i++) ...[
            SettingsTile(
              icon: menuItems[i].$1,
              title: menuItems[i].$2,
              onTap: () => context.push(menuItems[i].$3),
            ),
            if (i < menuItems.length - 1)
              Divider(
                height: 1,
                indent: 56,
                color: AppColors.outlineVariant.withValues(alpha: 0.3),
              ),
          ],
        ],
      ),
    );
  }
}
