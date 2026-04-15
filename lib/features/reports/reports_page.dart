// lib/features/reports/reports_page.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Reports', style: AppTextStyles.headlineM),
          const SizedBox(height: 4),
          Text('View and export system reports',
              style: AppTextStyles.bodyM),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              mainAxisSpacing: AppSpacing.md,
              crossAxisSpacing: AppSpacing.md,
              childAspectRatio: 1.6,
              children: [
                _ReportCard(
                  icon: Icons.timeline_rounded,
                  title: 'Activity Report',
                  description: 'Trip activity, requests and completions',
                  color: AppColors.primary,
                  onTap: () => context.go('/reports/activity'),
                ),
                _ReportCard(
                  icon: Icons.attach_money_rounded,
                  title: 'Financial Report',
                  description: 'Revenue, costs and billing summary',
                  color: AppColors.success,
                  onTap: () => context.go('/reports/financial'),
                ),
                _ReportCard(
                  icon: Icons.speed_rounded,
                  title: 'Performance Report',
                  description: 'Driver and fleet performance metrics',
                  color: AppColors.warning,
                  onTap: () => context.go('/reports/performance'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;
  final VoidCallback onTap;

  const _ReportCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.md,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: AppRadius.md,
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(title, style: AppTextStyles.headlineS),
              const SizedBox(height: 4),
              Text(description, style: AppTextStyles.bodyM),
              const Spacer(),
              Row(
                children: [
                  Text('View Report',
                      style: AppTextStyles.bodyM.copyWith(
                          color: color, fontWeight: FontWeight.w600)),
                  const SizedBox(width: 4),
                  Icon(Icons.arrow_forward, size: 14, color: color),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
