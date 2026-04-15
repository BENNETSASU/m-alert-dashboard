// lib/features/reports/performance_report_page.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';

class PerformanceReportPage extends StatelessWidget {
  const PerformanceReportPage({super.key});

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
                    Text('Performance Report',
                        style: AppTextStyles.headlineM),
                    Text('Driver ratings and response time metrics',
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
          Row(
            children: [
              _StatCard('Avg Response Time', '4.2 min',
                  Icons.timer_rounded, AppColors.primary),
              const SizedBox(width: AppSpacing.md),
              _StatCard('Avg Rating', '4.7 / 5.0',
                  Icons.star_rounded, AppColors.warning),
              const SizedBox(width: AppSpacing.md),
              _StatCard('On-Time Rate', '91.3%',
                  Icons.check_circle_rounded, AppColors.success),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Top Performing Drivers',
                              style: AppTextStyles.headlineS),
                          const SizedBox(height: AppSpacing.md),
                          ...List.generate(5, (i) => _DriverRankRow(i)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Rating Distribution',
                              style: AppTextStyles.headlineS),
                          const SizedBox(height: AppSpacing.md),
                          Expanded(
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.pie_chart_rounded,
                                      size: 64, color: AppColors.slate300),
                                  const SizedBox(height: AppSpacing.sm),
                                  Text('Chart with API data',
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
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  const _StatCard(this.title, this.value, this.icon, this.color);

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

class _DriverRankRow extends StatelessWidget {
  final int index;
  const _DriverRankRow(this.index);

  @override
  Widget build(BuildContext context) {
    final names = ['Kwame Mensah', 'Ama Owusu', 'Kofi Asante',
      'Abena Boateng', 'Yaw Darko'];
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: index == 0
                  ? AppColors.warning.withValues(alpha: 0.15)
                  : AppColors.slate100,
              borderRadius: AppRadius.full,
            ),
            child: Center(
              child: Text('${index + 1}',
                  style: AppTextStyles.bodyS.copyWith(
                      fontWeight: FontWeight.bold,
                      color: index == 0
                          ? AppColors.warning
                          : AppColors.slate600)),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
              child: Text(names[index], style: AppTextStyles.tableCell)),
          Row(
            children: [
              const Icon(Icons.star_rounded,
                  size: 14, color: AppColors.warning),
              const SizedBox(width: 2),
              Text('${4.9 - index * 0.1}',
                  style: AppTextStyles.bodyS.copyWith(
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }
}
