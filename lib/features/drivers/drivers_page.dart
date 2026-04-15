// lib/features/drivers/drivers_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';

class DriversPage extends ConsumerWidget {
  const DriversPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Drivers', style: AppTextStyles.headlineM),
                    const SizedBox(height: 4),
                    Text('Manage all registered drivers',
                        style: AppTextStyles.bodyM),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => context.go('/drivers/new'),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add Driver'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // Search + filters
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search drivers...',
                    prefixIcon: Icon(Icons.search, size: 18,
                        color: AppColors.slate400),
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

          // Table
          Expanded(
            child: Card(
              child: Column(
                children: [
                  // Table header
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                    decoration: const BoxDecoration(
                      border: Border(
                          bottom: BorderSide(color: AppColors.borderColor)),
                    ),
                    child: Row(
                      children: [
                        _TableHeader('NAME', flex: 3),
                        _TableHeader('PHONE', flex: 2),
                        _TableHeader('STATUS', flex: 2),
                        _TableHeader('TRIPS', flex: 1),
                        _TableHeader('ACTIONS', flex: 1),
                      ],
                    ),
                  ),
                  // Placeholder rows
                  Expanded(
                    child: ListView.builder(
                      itemCount: 8,
                      itemBuilder: (_, i) => _DriverRow(index: i,
                          context: context),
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

class _TableHeader extends StatelessWidget {
  final String label;
  final int flex;
  const _TableHeader(this.label, {this.flex = 1});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Text(label, style: AppTextStyles.tableHeader),
    );
  }
}

class _DriverRow extends StatelessWidget {
  final int index;
  final BuildContext context;
  const _DriverRow({required this.index, required this.context});

  @override
  Widget build(BuildContext _) {
    final names = [
      'Kwame Mensah', 'Ama Owusu', 'Kofi Asante', 'Abena Boateng',
      'Yaw Darko', 'Akosua Frimpong', 'Kojo Adjei', 'Efua Nyarko',
    ];
    final statuses = ['Active', 'Inactive', 'Active', 'Active',
      'On Trip', 'Active', 'Inactive', 'Active'];
    final statusColors = {
      'Active': AppColors.success,
      'Inactive': AppColors.slate400,
      'On Trip': AppColors.warning,
    };

    final name = names[index % names.length];
    final status = statuses[index % statuses.length];
    final color = statusColors[status] ?? AppColors.slate400;

    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.sm + 2),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.borderColor,
            width: 0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                  child: Text(name[0],
                      style: const TextStyle(
                          color: AppColors.primary, fontSize: 12,
                          fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 10),
                Text(name, style: AppTextStyles.tableCell),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text('+233 24 ${500 + index * 17} ${1000 + index * 31}',
                style: AppTextStyles.tableCell),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: AppRadius.full,
              ),
              child: Text(status,
                  style: AppTextStyles.bodyS.copyWith(
                      color: color, fontWeight: FontWeight.w600)),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text('${(index + 1) * 12}',
                style: AppTextStyles.tableCell),
          ),
          Expanded(
            flex: 1,
            child: Row(
              children: [
                IconButton(
                  onPressed: () =>
                      context.go('/drivers/${index + 1}/edit'),
                  icon: const Icon(Icons.edit_outlined, size: 16,
                      color: AppColors.slate500),
                  tooltip: 'Edit',
                  visualDensity: VisualDensity.compact,
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.delete_outline, size: 16,
                      color: AppColors.danger),
                  tooltip: 'Delete',
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
