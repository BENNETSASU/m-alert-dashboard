// lib/widgets/layout/topbar.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';
import '../../features/auth/auth_provider.dart';

class Topbar extends ConsumerWidget {
  final bool showMenuButton;
  const Topbar({super.key, this.showMenuButton = false});

  String _pageTitle(BuildContext context) {
    final loc = GoRouterState.of(context).uri.toString();
    if (loc.startsWith('/drivers/new')) return 'Add Driver';
    if (loc.contains('/drivers/') && loc.endsWith('/edit')) return 'Edit Driver';
    if (loc == '/drivers') return 'Drivers';
    if (loc.startsWith('/users/new')) return 'Add User';
    if (loc.contains('/users/') && loc.endsWith('/edit')) return 'Edit User';
    if (loc == '/users') return 'Users';
    if (loc == '/reports/activity') return 'Activity Report';
    if (loc == '/reports/financial') return 'Financial Report';
    if (loc == '/reports/performance') return 'Performance Report';
    if (loc == '/reports') return 'Reports';
    if (loc == '/geo/regions') return 'Regions';
    if (loc == '/geo/districts') return 'Districts';
    if (loc == '/alerts') return 'Alerts';
    if (loc == '/approvals') return 'Approvals';
    if (loc == '/facilities') return 'Facilities';
    if (loc == '/settings') return 'Settings';
    // ── New routes ────────────────────────────────────────────────────────────
    if (loc.startsWith('/incoming-cars/')) return 'Car Detail';
    if (loc == '/incoming-cars') return 'Incoming Cars';
    return 'Dashboard';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final title = _pageTitle(context);

    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.borderColor, width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        children: [
          if (showMenuButton)
            IconButton(
              onPressed: () => Scaffold.of(context).openDrawer(),
              icon: const Icon(Icons.menu_rounded,
                  color: AppColors.slate700, size: 22),
            ),

          Text(title, style: AppTextStyles.headlineS),

          const Spacer(),

          if (MediaQuery.of(context).size.width >= 900)
            SizedBox(
              width: 240,
              height: 36,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search...',
                  hintStyle: AppTextStyles.bodyM,
                  prefixIcon: const Icon(Icons.search,
                      size: 16, color: AppColors.slate400),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: AppRadius.full,
                    borderSide:
                        const BorderSide(color: AppColors.borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: AppRadius.full,
                    borderSide:
                        const BorderSide(color: AppColors.borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: AppRadius.full,
                    borderSide: const BorderSide(
                        color: AppColors.primary, width: 1.5),
                  ),
                  filled: true,
                  fillColor: AppColors.slate50,
                ),
              ),
            ),

          const SizedBox(width: AppSpacing.md),

          Stack(
            children: [
              IconButton(
                onPressed: () => context.go('/alerts'),
                icon: const Icon(Icons.notifications_outlined,
                    color: AppColors.slate600, size: 22),
                tooltip: 'Alerts',
              ),
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.danger,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: AppSpacing.sm),

          if (user != null)
            PopupMenuButton<String>(
              offset: const Offset(0, 44),
              onSelected: (value) async {
                if (value == 'logout') {
                  await ref.read(authProvider.notifier).logout();
                  if (context.mounted) context.go('/login');
                } else if (value == 'settings') {
                  context.go('/settings');
                }
              },
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      user.fullName.isNotEmpty
                          ? user.fullName[0].toUpperCase()
                          : 'A',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (MediaQuery.of(context).size.width >= 900) ...[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          user.fullName,
                          style: AppTextStyles.tableCell
                              .copyWith(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          user.role.replaceAll('_', ' ').toUpperCase(),
                          style: AppTextStyles.bodyS,
                        ),
                      ],
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.keyboard_arrow_down,
                        size: 16, color: AppColors.slate500),
                  ],
                ],
              ),
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: 'settings',
                  child: Row(
                    children: const [
                      Icon(Icons.settings_outlined,
                          size: 16, color: AppColors.slate600),
                      SizedBox(width: 8),
                      Text('Settings'),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                PopupMenuItem(
                  value: 'logout',
                  child: Row(
                    children: const [
                      Icon(Icons.logout_rounded,
                          size: 16, color: AppColors.danger),
                      SizedBox(width: 8),
                      Text('Logout',
                          style: TextStyle(color: AppColors.danger)),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}