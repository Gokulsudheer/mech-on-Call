import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key,
    required this.totalServices,
    required this.totalSpent,
    required this.averageRating,
  });

  final int totalServices;
  final String totalSpent;
  final double averageRating;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isTablet = screenWidth > 600;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.base),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, Color(0xFF2A5298)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: isTablet
          ? Row(
              children: [
                _SummaryItem(
                  value: '$totalServices',
                  label: 'Total Services',
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppColors.onPrimary.withValues(alpha: 0.2),
                ),
                _SummaryItem(
                  value: totalSpent,
                  label: 'Total Spent',
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppColors.onPrimary.withValues(alpha: 0.2),
                ),
                _SummaryItem(
                  value: averageRating.toStringAsFixed(1),
                  label: 'Avg Rating',
                  icon: Icons.star_rounded,
                ),
              ],
            )
          : Row(
              children: [
                Expanded(
                  child: _SummaryItem(
                    value: '$totalServices',
                    label: 'Total Services',
                  ),
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppColors.onPrimary.withValues(alpha: 0.2),
                ),
                Expanded(
                  child: _SummaryItem(
                    value: totalSpent,
                    label: 'Total Spent',
                  ),
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: AppColors.onPrimary.withValues(alpha: 0.2),
                ),
                Expanded(
                  child: _SummaryItem(
                    value: averageRating.toStringAsFixed(1),
                    label: 'Avg Rating',
                    icon: Icons.star_rounded,
                  ),
                ),
              ],
            ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({
    required this.value,
    required this.label,
    this.icon,
  });

  final String value;
  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 16, color: const Color(0xFFF5A623)),
                const SizedBox(width: AppSpacing.xxs),
              ],
              Text(
                value,
                style: AppTextStyles.titleLarge.copyWith(
                  color: AppColors.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.onPrimary.withValues(alpha: 0.8),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
