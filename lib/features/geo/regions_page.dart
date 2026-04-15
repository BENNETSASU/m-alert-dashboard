// lib/features/geo/regions_page.dart
import 'package:flutter/material.dart';
import '../../core/theme.dart';

class RegionsPage extends StatelessWidget {
  const RegionsPage({super.key});

  static const _regions = [
    ('Greater Accra', 'GA', 12, 'Active'),
    ('Ashanti', 'ASH', 8, 'Active'),
    ('Western', 'WR', 5, 'Active'),
    ('Eastern', 'ER', 6, 'Active'),
    ('Central', 'CR', 4, 'Active'),
    ('Northern', 'NR', 3, 'Inactive'),
  ];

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
                    Text('Regions', style: AppTextStyles.headlineM),
                    const SizedBox(height: 4),
                    Text('Manage geographic service regions',
                        style: AppTextStyles.bodyM),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add Region'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              mainAxisSpacing: AppSpacing.md,
              crossAxisSpacing: AppSpacing.md,
              childAspectRatio: 2.0,
              children: _regions
                  .map((r) => _RegionCard(
                        name: r.$1,
                        code: r.$2,
                        districts: r.$3,
                        status: r.$4,
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _RegionCard extends StatelessWidget {
  final String name;
  final String code;
  final int districts;
  final String status;
  const _RegionCard(
      {required this.name,
      required this.code,
      required this.districts,
      required this.status});

  @override
  Widget build(BuildContext context) {
    final isActive = status == 'Active';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: AppRadius.sm,
                  ),
                  child: Text(code,
                      style: AppTextStyles.label.copyWith(
                          color: AppColors.primary)),
                ),
                const Spacer(),
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.success : AppColors.slate400,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 4),
                Text(status,
                    style: AppTextStyles.bodyS.copyWith(
                        color: isActive
                            ? AppColors.success
                            : AppColors.slate400)),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(name, style: AppTextStyles.headlineS),
            const SizedBox(height: 4),
            Text('$districts districts',
                style: AppTextStyles.bodyM),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {},
                  child: const Text('Edit'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
