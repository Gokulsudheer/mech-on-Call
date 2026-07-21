import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/models/booking_model.dart';
import '../../../shared/widgets/history_card.dart';
import '../../../shared/widgets/summary_card.dart';

enum _Filter { all, completed, cancelled, thisMonth, lastMonth }

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  _Filter _selectedFilter = _Filter.all;
  String _searchQuery = '';

  List<BookingModel> get _filteredBookings {
    final now = DateTime(2026, 7, 20);

    return BookingModel.historyBookings.where((booking) {
      final matchesSearch = _searchQuery.isEmpty ||
          booking.mechanicName
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          booking.service
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          booking.vehicle
              .toLowerCase()
              .contains(_searchQuery.toLowerCase());

      if (!matchesSearch) return false;

      return switch (_selectedFilter) {
        _Filter.all => true,
        _Filter.completed => booking.status == BookingStatus.completed,
        _Filter.cancelled => booking.status == BookingStatus.cancelled,
        _Filter.thisMonth => _isSameMonth(booking.bookingDate, now),
        _Filter.lastMonth =>
          _isSameMonth(booking.bookingDate, DateTime(2026, 6)),
      };
    }).toList();
  }

  bool _isSameMonth(String dateStr, DateTime target) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final parts = dateStr.split(' ');
    if (parts.length < 3) return false;
    final day = int.tryParse(parts[0]);
    final monthIndex = months.indexOf(parts[1]);
    final year = int.tryParse(parts[2]);
    if (day == null || monthIndex == -1 || year == null) return false;
    return year == target.year && (monthIndex + 1) == target.month;
  }

  int get _totalServices => _filteredBookings.length;

  String get _totalSpent {
    final total = _filteredBookings.fold<int>(0, (sum, b) {
      final amount = b.amount.replaceAll('₹', '').replaceAll(',', '');
      return sum + (int.tryParse(amount) ?? 0);
    });
    return '₹$total';
  }

  double get _averageRating {
    final rated =
        _filteredBookings.where((b) => b.userRating != null).toList();
    if (rated.isEmpty) return 0;
    final sum = rated.fold<double>(0, (s, b) => s + b.userRating!);
    return sum / rated.length;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isTablet = screenWidth > 600;
    final horizontalPadding = isTablet ? AppSpacing.xxxl : AppSpacing.base;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                AppSpacing.base,
                horizontalPadding,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Service History',
                    style: AppTextStyles.headlineSmall.copyWith(
                      color: AppColors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    'View all your completed and cancelled services.',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.base),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: SummaryCard(
                totalServices: _totalServices,
                totalSpent: _totalSpent,
                averageRating: _averageRating,
              ),
            ),
            const SizedBox(height: AppSpacing.base),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: TextField(
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  hintText: 'Search by mechanic, service, or vehicle...',
                  hintStyle: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.onSurfaceVariant.withValues(alpha: 0.6),
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppColors.onSurfaceVariant,
                    size: 22,
                  ),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            color: AppColors.onSurfaceVariant,
                            size: 20,
                          ),
                          onPressed: () =>
                              setState(() => _searchQuery = ''),
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.surface,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.base,
                    vertical: AppSpacing.md,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    borderSide: BorderSide(
                      color: AppColors.outlineVariant.withValues(alpha: 0.3),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 1.5,
                    ),
                  ),
                ),
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.onSurface,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding:
                    EdgeInsets.symmetric(horizontal: horizontalPadding),
                itemCount: _Filter.values.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final filter = _Filter.values[index];
                  final isSelected = _selectedFilter == filter;
                  return ChoiceChip(
                    label: Text(_filterLabel(filter)),
                    selected: isSelected,
                    onSelected: (_) =>
                        setState(() => _selectedFilter = filter),
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.surface,
                    labelStyle: AppTextStyles.labelMedium.copyWith(
                      color: isSelected
                          ? AppColors.onPrimary
                          : AppColors.onSurfaceVariant,
                    ),
                    side: BorderSide(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.outlineVariant,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(AppRadius.full),
                    ),
                    showCheckmark: false,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Expanded(
              child: _filteredBookings.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPadding,
                        0,
                        horizontalPadding,
                        AppSpacing.base,
                      ),
                      itemCount: _filteredBookings.length,
                      itemBuilder: (context, index) {
                        return HistoryCard(
                          booking: _filteredBookings[index],
                          onViewInvoice: () {
                            context.push(
                              '/invoice',
                              extra: _filteredBookings[index],
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerLow,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.search_off_rounded,
              size: 40,
              color: AppColors.onSurfaceVariant.withValues(alpha: 0.4),
            ),
          ),
          const SizedBox(height: AppSpacing.base),
          Text(
            'No service history found.',
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Try a different search or filter.',
            style: AppTextStyles.bodyMedium.copyWith(
              color:
                  AppColors.onSurfaceVariant.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }

  String _filterLabel(_Filter filter) => switch (filter) {
        _Filter.all => 'All',
        _Filter.completed => 'Completed',
        _Filter.cancelled => 'Cancelled',
        _Filter.thisMonth => 'This Month',
        _Filter.lastMonth => 'Last Month',
      };
}
