import 'package:flutter/material.dart';

import '../../Core/theme/app_colors.dart';
import '../../Core/theme/app_radius.dart';
import '../../Core/theme/app_spacing.dart';
import '../../Core/theme/app_text_styles.dart';
import '../../Infra/api/models/mechanic_model.dart';

class MechanicCard extends StatelessWidget {
  const MechanicCard({
    super.key,
    required this.mechanic,
    this.onView,
  });

  final MechanicModel mechanic;
  final VoidCallback? onView;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(AppSpacing.base),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  image: mechanic.photoUrl != null
                      ? DecorationImage(
                          image: NetworkImage(mechanic.photoUrl!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: mechanic.photoUrl == null
                    ? const Icon(
                        Icons.person_rounded,
                        color: AppColors.primary,
                        size: 28,
                      )
                    : null,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mechanic.name,
                      style: AppTextStyles.titleSmall.copyWith(
                        color: AppColors.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 14,
                          color: Color(0xFFF5A623),
                        ),
                        const SizedBox(width: 2),
                        Text(
                          mechanic.rating.toString(),
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xxs + 1,
                ),
                decoration: BoxDecoration(
                  color: mechanic.isAvailable
                      ? const Color(0xFFE6F9E8)
                      : AppColors.errorContainer,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text(
                  mechanic.isAvailable ? 'Available' : 'Busy',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: mechanic.isAvailable
                        ? const Color(0xFF1B7A2B)
                        : AppColors.onErrorContainer,
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          if (mechanic.specialty != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              mechanic.specialty!,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          if (mechanic.experience != null) ...[
            const SizedBox(height: AppSpacing.xxs),
            Row(
              children: [
                Icon(
                  Icons.work_outline_rounded,
                  size: 12,
                  color: AppColors.onSurfaceVariant.withValues(alpha: 0.7),
                ),
                const SizedBox(width: AppSpacing.xxs),
                Text(
                  mechanic.experience!,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.onSurfaceVariant.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Icon(
                  Icons.location_on_outlined,
                  size: 12,
                  color: AppColors.onSurfaceVariant.withValues(alpha: 0.7),
                ),
                const SizedBox(width: AppSpacing.xxs),
                Text(
                  mechanic.distance,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.onSurfaceVariant.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
          if (mechanic.tags.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: mechanic.tags.map((tag) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Text(
                    tag,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                      fontSize: 10,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            width: double.infinity,
            height: 34,
            child: OutlinedButton(
              onPressed: onView,
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                side: const BorderSide(color: AppColors.primary, width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
              ),
              child: Text(
                'View Details',
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
