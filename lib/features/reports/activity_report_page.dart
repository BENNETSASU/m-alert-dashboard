// lib/features/reports/activity_report_page.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';

class ActivityReportPage extends StatelessWidget {
  const ActivityReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => context.go('/reports'),
                icon: const Icon(Icons.arrow_back_rounded),
                style: IconButton.styleFrom(
                    foregroundColor: AppColors.slate600),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Activity Report', style: AppTextStyles.headlineM),
                    Text('Trip activity and request trends',
                        style: AppTextStyles.bodyM),
                  ],
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download_outlined, size: 16),
                label: const Text('Export'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          // Date filter row
          Row(
            children: [
              _DateChip('Today', selected: false),
              _DateChip('This Week', selected: true),
              _DateChip('This Month', selected: false),
              _DateChip('Custom', selected: false),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          // Summary cards
          Row(
            children: [
              _SummaryCard('Total Trips', '1,248', Icons.directions_car_rounded,
                  AppColors.primary),
              const SizedBox(width: AppSpacing.md),
              _SummaryCard('Completed', '1,109', Icons.check_circle_rounded,
                  AppColors.success),
              const SizedBox(width: AppSpacing.md),
              _SummaryCard('Cancelled', '87', Icons.cancel_rounded,
                  AppColors.danger),
              const SizedBox(width: AppSpacing.md),
              _SummaryCard('Pending', '52', Icons.pending_rounded,
                  AppColors.warning),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Trip Activity Over Time',
                        style: AppTextStyles.headlineS),
                    const SizedBox(height: AppSpacing.md),
                    Expanded(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.bar_chart_rounded,
                                size: 64, color: AppColors.slate300),
                            const SizedBox(height: AppSpacing.sm),
                            Text('Chart renders with real API data',
                                style: AppTextStyles.bodyM),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DateChip extends StatelessWidget {
  final String label;
  final bool selected;
  const _DateChip(this.label, {required this.selected});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) {},
        selectedColor: AppColors.primary.withValues(alpha: 0.1),
        checkmarkColor: AppColors.primary,
        labelStyle: AppTextStyles.bodyM.copyWith(
          color: selected ? AppColors.primary : AppColors.slate600,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
        ),
        side: BorderSide(
          color: selected ? AppColors.primary : AppColors.borderColor,
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  const _SummaryCard(this.title, this.value, this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: AppRadius.md,
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value,
                      style: AppTextStyles.headlineS.copyWith(color: color)),
                  Text(title, style: AppTextStyles.bodyS),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
