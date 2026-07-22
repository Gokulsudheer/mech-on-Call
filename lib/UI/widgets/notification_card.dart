import 'package:flutter/material.dart';

import '../../Core/theme/app_colors.dart';
import '../../Core/theme/app_radius.dart';
import '../../Core/theme/app_spacing.dart';
import '../../Core/theme/app_text_styles.dart';
import '../../Infra/api/models/notification_model.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    this.onTap,
  });

  final NotificationItem notification;
  final VoidCallback? onTap;

  static final _iconMap = <String, IconData>{
    'check_circle': Icons.check_circle_rounded,
    'person_add': Icons.person_add_rounded,
    'directions_car': Icons.directions_car_rounded,
    'task_alt': Icons.task_alt_rounded,
    'payment': Icons.payment_rounded,
    'local_offer': Icons.local_offer_rounded,
    'card_giftcard': Icons.card_giftcard_rounded,
    'system_update': Icons.system_update_rounded,
    'waving_hand': Icons.waving_hand_rounded,
    'notifications_active': Icons.notifications_active_rounded,
    'sell': Icons.sell_rounded,
    'account_balance_wallet': Icons.account_balance_wallet_rounded,
  };

  Color get _iconColor {
    switch (notification.category) {
      case NotificationCategory.bookings:
        return AppColors.primary;
      case NotificationCategory.promotions:
        return AppColors.secondary;
      case NotificationCategory.system:
        return const Color(0xFF2E7D32);
    }
  }

  Color get _iconBg {
    switch (notification.category) {
      case NotificationCategory.bookings:
        return AppColors.primaryContainer;
      case NotificationCategory.promotions:
        return AppColors.secondaryContainer;
      case NotificationCategory.system:
        return const Color(0xFFE8F5E9);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.base),
        decoration: BoxDecoration(
          color: notification.isRead
              ? AppColors.surface
              : AppColors.primaryContainer.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: notification.isRead
              ? null
              : Border.all(
                  color: AppColors.primary.withValues(alpha: 0.2),
                ),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _iconBg,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(
                _iconMap[notification.iconKey] ?? Icons.notifications_rounded,
                color: _iconColor,
                size: 22,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: AppTextStyles.titleSmall.copyWith(
                            color: AppColors.onSurface,
                            fontWeight: notification.isRead
                                ? FontWeight.w500
                                : FontWeight.w700,
                          ),
                        ),
                      ),
                      if (!notification.isRead)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    notification.description,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    notification.time,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.onSurfaceVariant.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
