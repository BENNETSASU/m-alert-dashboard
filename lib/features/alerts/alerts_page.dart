// lib/features/alerts/alerts_page.dart
import 'package:flutter/material.dart';
import '../../core/theme.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Alerts', style: AppTextStyles.headlineM),
                    const SizedBox(height: 4),
                    Text('System notifications and alerts',
                        style: AppTextStyles.bodyM),
                  ],
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.done_all_rounded, size: 16),
                label: const Text('Mark All Read'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          // Filter tabs
          Row(
            children: [
              _AlertTab('All', count: 24, selected: true),
              _AlertTab('Critical', count: 3, selected: false),
              _AlertTab('Warnings', count: 8, selected: false),
              _AlertTab('Info', count: 13, selected: false),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: ListView.separated(
              itemCount: 8,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: AppSpacing.sm),
              itemBuilder: (_, i) => _AlertCard(index: i),
            ),
          ),
        ],
      ),
    );
  }
}

class _AlertTab extends StatelessWidget {
  final String label;
  final int count;
  final bool selected;
  const _AlertTab(this.label, {required this.count, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: FilterChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label),
            const SizedBox(width: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.primary.withValues(alpha: 0.2)
                    : AppColors.slate200,
                borderRadius: AppRadius.full,
              ),
              child: Text('$count',
                  style: AppTextStyles.bodyS.copyWith(
                      fontWeight: FontWeight.w700,
                      color: selected
                          ? AppColors.primary
                          : AppColors.slate600)),
            ),
          ],
        ),
        selected: selected,
        onSelected: (_) {},
        selectedColor: AppColors.primary.withValues(alpha: 0.1),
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

class _AlertCard extends StatelessWidget {
  final int index;
  const _AlertCard({required this.index});

  @override
  Widget build(BuildContext context) {
    final types = ['critical', 'warning', 'info', 'warning',
      'info', 'critical', 'info', 'warning'];
    final titles = [
      'Driver unresponsive for 30+ minutes',
      'Trip #1042 delayed beyond threshold',
      'New driver registration pending approval',
      'Facility capacity at 90%',
      'Monthly report ready for review',
      'Emergency request unassigned for 10+ min',
      'System maintenance scheduled for Sunday',
      'Driver rating dropped below 3.5',
    ];
    final times = ['2 min ago', '15 min ago', '1 hr ago', '2 hr ago',
      '3 hr ago', '5 hr ago', '6 hr ago', '1 day ago'];

    final type = types[index % types.length];
    final Color color;
    final IconData icon;

    switch (type) {
      case 'critical':
        color = AppColors.danger;
        icon = Icons.error_rounded;
        break;
      case 'warning':
        color = AppColors.warning;
        icon = Icons.warning_rounded;
        break;
      default:
        color = AppColors.info;
        icon = Icons.info_rounded;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: AppRadius.md,
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(titles[index % titles.length],
                            style: AppTextStyles.tableCell.copyWith(
                                fontWeight: FontWeight.w600)),
                      ),
                      Text(times[index % times.length],
                          style: AppTextStyles.bodyS),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('Requires immediate attention',
                      style: AppTextStyles.bodyM),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Row(
              children: [
                TextButton(onPressed: () {}, child: const Text('View')),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.close, size: 16,
                      color: AppColors.slate400),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
