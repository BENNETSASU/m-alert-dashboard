// lib/features/geo/districts_page.dart
import 'package:flutter/material.dart';
import '../../core/theme.dart';

class DistrictsPage extends StatelessWidget {
  const DistrictsPage({super.key});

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
                    Text('Districts', style: AppTextStyles.headlineM),
                    const SizedBox(height: 4),
                    Text('Manage districts within regions',
                        style: AppTextStyles.bodyM),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add District'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search districts...',
                    prefixIcon: Icon(Icons.search,
                        size: 18, color: AppColors.slate400),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              SizedBox(
                width: 200,
                child: DropdownButtonFormField<String>(
                  decoration:
                      const InputDecoration(hintText: 'Filter by region'),
                  items: const [
                    DropdownMenuItem(
                        value: 'ga', child: Text('Greater Accra')),
                    DropdownMenuItem(
                        value: 'ash', child: Text('Ashanti')),
                    DropdownMenuItem(
                        value: 'wr', child: Text('Western')),
                  ],
                  onChanged: (_) {},
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: Card(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                    decoration: const BoxDecoration(
                      border: Border(
                          bottom: BorderSide(color: AppColors.borderColor)),
                    ),
                    child: const Row(
                      children: [
                        _TH('DISTRICT', flex: 3),
                        _TH('REGION', flex: 2),
                        _TH('FACILITIES', flex: 2),
                        _TH('STATUS', flex: 2),
                        _TH('ACTIONS', flex: 1),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: 10,
                      itemBuilder: (_, i) => _DistrictRow(i),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TH extends StatelessWidget {
  final String label;
  final int flex;
  const _TH(this.label, {this.flex = 1});

  @override
  Widget build(BuildContext context) => Expanded(
      flex: flex, child: Text(label, style: AppTextStyles.tableHeader));
}

class _DistrictRow extends StatelessWidget {
  final int index;
  const _DistrictRow(this.index);

  @override
  Widget build(BuildContext context) {
    final districts = [
      'Accra Metropolitan', 'Tema Metropolitan', 'Kumasi Metropolitan',
      'Asante Akim North', 'Sekondi-Takoradi', 'Cape Coast',
      'Tamale Metropolitan', 'Bolgatanga', 'Sunyani', 'Techiman',
    ];
    final regions = [
      'Greater Accra', 'Greater Accra', 'Ashanti', 'Ashanti',
      'Western', 'Central', 'Northern', 'Upper East', 'Bono', 'Bono East',
    ];

    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.sm + 2),
      decoration: const BoxDecoration(
        border: Border(
            bottom: BorderSide(color: AppColors.borderColor, width: 0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(districts[index % districts.length],
                style: AppTextStyles.tableCell),
          ),
          Expanded(
            flex: 2,
            child: Text(regions[index % regions.length],
                style: AppTextStyles.tableCell),
          ),
          Expanded(
            flex: 2,
            child: Text('${(index + 1) * 2}',
                style: AppTextStyles.tableCell),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.1),
                borderRadius: AppRadius.full,
              ),
              child: Text('Active',
                  style: AppTextStyles.bodyS.copyWith(
                      color: AppColors.success, fontWeight: FontWeight.w600)),
            ),
          ),
          Expanded(
            flex: 1,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.edit_outlined,
                  size: 16, color: AppColors.slate500),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
    );
  }
}
