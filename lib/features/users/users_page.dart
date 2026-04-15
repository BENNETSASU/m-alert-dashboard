// lib/features/users/users_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';

class UsersPage extends ConsumerWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                    Text('Users', style: AppTextStyles.headlineM),
                    const SizedBox(height: 4),
                    Text('Manage admin and staff accounts',
                        style: AppTextStyles.bodyM),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => context.go('/users/new'),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add User'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search users...',
                    prefixIcon:
                        Icon(Icons.search, size: 18, color: AppColors.slate400),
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
                        _TH('NAME', flex: 3),
                        _TH('EMAIL', flex: 3),
                        _TH('ROLE', flex: 2),
                        _TH('STATUS', flex: 2),
                        _TH('ACTIONS', flex: 1),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: 7,
                      itemBuilder: (_, i) => _UserRow(index: i,
                          ctx: context),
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

class _UserRow extends StatelessWidget {
  final int index;
  final BuildContext ctx;
  const _UserRow({required this.index, required this.ctx});

  @override
  Widget build(BuildContext _) {
    final names = ['Admin User', 'Sarah Acheampong', 'Michael Tetteh',
      'Grace Asare', 'Daniel Opoku', 'Priscilla Quaye', 'Emmanuel Boadu'];
    final roles = ['Super Admin', 'Admin', 'Dispatcher', 'Admin',
      'Dispatcher', 'Admin', 'Dispatcher'];
    final roleColors = {
      'Super Admin': AppColors.danger,
      'Admin': AppColors.primary,
      'Dispatcher': AppColors.warning,
    };

    final name = names[index % names.length];
    final role = roles[index % roles.length];
    final color = roleColors[role] ?? AppColors.slate500;
    final email = '${name.split(' ').last.toLowerCase()}@malert.com';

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
            child: Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: color.withValues(alpha: 0.1),
                  child: Text(name[0],
                      style: TextStyle(
                          color: color, fontSize: 12,
                          fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 10),
                Text(name, style: AppTextStyles.tableCell),
              ],
            ),
          ),
          Expanded(flex: 3,
              child: Text(email, style: AppTextStyles.tableCell)),
          Expanded(
            flex: 2,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: AppRadius.full,
              ),
              child: Text(role,
                  style: AppTextStyles.bodyS.copyWith(
                      color: color, fontWeight: FontWeight.w600)),
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.success,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text('Active', style: AppTextStyles.bodyS.copyWith(
                    color: AppColors.success)),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Row(
              children: [
                IconButton(
                  onPressed: () => ctx.go('/users/${index + 1}/edit'),
                  icon: const Icon(Icons.edit_outlined, size: 16,
                      color: AppColors.slate500),
                  visualDensity: VisualDensity.compact,
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.delete_outline, size: 16,
                      color: AppColors.danger),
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
