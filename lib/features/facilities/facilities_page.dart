// lib/features/facilities/facilities_page.dart
import 'package:flutter/material.dart';
import '../../core/theme.dart';

class FacilitiesPage extends StatelessWidget {
  const FacilitiesPage({super.key});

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
                    Text('Facilities', style: AppTextStyles.headlineM),
                    const SizedBox(height: 4),
                    Text('Hospitals, clinics and health facilities',
                        style: AppTextStyles.bodyM),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add Facility'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search facilities...',
                    prefixIcon: Icon(Icons.search,
                        size: 18, color: AppColors.slate400),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.filter_list, size: 16),
                label: const Text('Filter'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: AppSpacing.md,
                crossAxisSpacing: AppSpacing.md,
                childAspectRatio: 1.5,
              ),
              itemCount: 9,
              itemBuilder: (_, i) => _FacilityCard(index: i),
            ),
          ),
        ],
      ),
    );
  }
}

class _FacilityCard extends StatelessWidget {
  final int index;
  const _FacilityCard({required this.index});

  @override
  Widget build(BuildContext context) {
    final facilities = [
      ('Korle Bu Teaching Hospital', 'Teaching Hospital', 'Greater Accra'),
      ('Komfo Anokye Teaching Hospital', 'Teaching Hospital', 'Ashanti'),
      ('Ridge Hospital', 'Regional Hospital', 'Greater Accra'),
      ('37 Military Hospital', 'Military Hospital', 'Greater Accra'),
      ('Cape Coast Teaching Hospital', 'Teaching Hospital', 'Central'),
      ('Tamale Teaching Hospital', 'Teaching Hospital', 'Northern'),
      ('Effia-Nkwanta Regional Hospital', 'Regional Hospital', 'Western'),
      ('Ho Teaching Hospital', 'Teaching Hospital', 'Volta'),
      ('Bolgatanga Regional Hospital', 'Regional Hospital', 'Upper East'),
    ];

    final f = facilities[index % facilities.length];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: AppRadius.md,
                  ),
                  child: const Icon(Icons.local_hospital_rounded,
                      color: AppColors.primary, size: 20),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.1),
                    borderRadius: AppRadius.full,
                  ),
                  child: Text('Active',
                      style: AppTextStyles.bodyS.copyWith(
                          color: AppColors.success,
                          fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(f.$1,
                style: AppTextStyles.headlineS,
                maxLines: 2,
                overflow: TextOverflow.ellipsis),
            const SizedBox(height: 2),
            Text(f.$2, style: AppTextStyles.bodyM),
            const Spacer(),
            Row(
              children: [
                const Icon(Icons.location_on_outlined,
                    size: 12, color: AppColors.slate400),
                const SizedBox(width: 4),
                Text(f.$3, style: AppTextStyles.bodyS),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    minimumSize: const Size(40, 28),
                    padding: EdgeInsets.zero,
                  ),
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
