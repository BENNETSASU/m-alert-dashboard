// lib/features/reports/financial_report_page.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';

class FinancialReportPage extends StatelessWidget {
  const FinancialReportPage({super.key});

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
                    Text('Financial Report', style: AppTextStyles.headlineM),
                    Text('Revenue, billing and cost breakdown',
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
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Total Revenue',
                            style: AppTextStyles.bodyM),
                        const SizedBox(height: 4),
                        Text('GHS 84,320',
                            style: AppTextStyles.headlineM.copyWith(
                                color: AppColors.success)),
                        Text('+12.4% from last month',
                            style: AppTextStyles.bodyS.copyWith(
                                color: AppColors.success)),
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
                        Text('Total Costs', style: AppTextStyles.bodyM),
                        const SizedBox(height: 4),
                        Text('GHS 31,450',
                            style: AppTextStyles.headlineM.copyWith(
                                color: AppColors.danger)),
                        Text('+3.1% from last month',
                            style: AppTextStyles.bodyS.copyWith(
                                color: AppColors.danger)),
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
                        Text('Net Profit', style: AppTextStyles.bodyM),
                        const SizedBox(height: 4),
                        Text('GHS 52,870',
                            style: AppTextStyles.headlineM.copyWith(
                                color: AppColors.primary)),
                        Text('+18.7% from last month',
                            style: AppTextStyles.bodyS.copyWith(
                                color: AppColors.primary)),
                      ],
                    ),
                  ),
                ),
              ),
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
                    Text('Revenue vs Costs', style: AppTextStyles.headlineS),
                    const SizedBox(height: AppSpacing.md),
                    Expanded(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.show_chart_rounded,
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
