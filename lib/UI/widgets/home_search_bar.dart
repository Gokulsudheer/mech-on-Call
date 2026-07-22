import 'package:flutter/material.dart';

import '../../Core/theme/app_colors.dart';
import '../../Core/theme/app_radius.dart';
import '../../Core/theme/app_spacing.dart';
import '../../Core/theme/app_text_styles.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.full),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        readOnly: true,
        onTap: () {},
        decoration: InputDecoration(
          hintText: 'Search mechanics or services',
          hintStyle: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.onSurfaceVariant.withValues(alpha: 0.7),
          ),
          prefixIcon: const Padding(
            padding: EdgeInsets.only(left: AppSpacing.base, right: AppSpacing.sm),
            child: Icon(
              Icons.search_rounded,
              color: AppColors.onSurfaceVariant,
              size: 22,
            ),
          ),
          suffixIcon: Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.mic_rounded,
                color: AppColors.primary,
                size: 22,
              ),
            ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: AppSpacing.md,
          ),
        ),
      ),
    );
  }
}
