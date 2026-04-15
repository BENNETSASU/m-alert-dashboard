// lib/widgets/layout/sidebar.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';
import '../../features/auth/auth_provider.dart';

class Sidebar extends ConsumerWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final isFacilityManager = ref.watch(isFacilityManagerProvider);
    final location = GoRouterState.of(context).uri.toString();

    return Container(
      width: 256,
      color: AppColors.sidebarBg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Brand header ──────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: AppRadius.sm,
                  ),
                  child: const Icon(Icons.local_hospital_rounded,
                      color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('MAlert', style: AppTextStyles.brandTitle),
                    Text(
                      isFacilityManager ? 'Facility Manager' : 'Admin Dashboard',
                      style: AppTextStyles.bodyS.copyWith(
                          color: AppColors.slate500, fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Divider(color: AppColors.slate800, thickness: 1, height: 1),
          ),
          const SizedBox(height: 12),

          // ── Nav items ─────────────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: isFacilityManager
                  ? _FacilityManagerNav(location: location)
                  : _SuperAdminNav(location: location),
            ),
          ),

          // ── User profile + logout ─────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Divider(color: AppColors.slate800, thickness: 1, height: 1),
          ),
          if (user != null)
            Padding(
              padding: const EdgeInsets.all(12),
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
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.fullName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          user.role.replaceAll('_', ' ').toUpperCase(),
                          style: TextStyle(
                            color: AppColors.slate500,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () async {
                      await ref.read(authProvider.notifier).logout();
                      if (context.mounted) context.go('/login');
                    },
                    icon: const Icon(Icons.logout_rounded,
                        color: AppColors.slate500, size: 18),
                    tooltip: 'Logout',
                    style: IconButton.styleFrom(
                      minimumSize: const Size(32, 32),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ],
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextButton.icon(
                onPressed: () async {
                  await ref.read(authProvider.notifier).logout();
                  if (context.mounted) context.go('/login');
                },
                icon: const Icon(Icons.logout_rounded,
                    color: AppColors.slate400, size: 16),
                label: const Text('Logout',
                    style: TextStyle(color: AppColors.slate400, fontSize: 13)),
              ),
            ),
        ],
      ),
    );
  }
}

// ── Facility Manager navigation (restricted) ──────────────────────────────────

class _FacilityManagerNav extends StatelessWidget {
  final String location;
  const _FacilityManagerNav({required this.location});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionLabel('OVERVIEW'),
        _NavItem(
          icon: Icons.grid_view_rounded,
          title: 'Dashboard',
          route: '/dashboard',
          currentLocation: location,
        ),
        _NavItem(
          icon: Icons.notifications_rounded,
          title: 'Alerts',
          route: '/alerts',
          currentLocation: location,
          badge: '3', // TODO: connect to real alert count
        ),
        _NavItem(
          icon: Icons.approval_rounded,
          title: 'Approvals',
          route: '/approvals',
          currentLocation: location,
        ),

        const SizedBox(height: 16),
        _SectionLabel('OPERATIONS'),
        _NavItem(
          icon: Icons.directions_car_rounded,
          title: 'Incoming Cars',
          route: '/incoming-cars',
          currentLocation: location,
          badge: 'LIVE',
          badgeColor: AppColors.success,
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}

// ── Super Admin navigation (full access) ──────────────────────────────────────

class _SuperAdminNav extends StatelessWidget {
  final String location;
  const _SuperAdminNav({required this.location});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionLabel('OVERVIEW'),
        _NavItem(
          icon: Icons.grid_view_rounded,
          title: 'Dashboard',
          route: '/dashboard',
          currentLocation: location,
        ),
        _NavItem(
          icon: Icons.notifications_rounded,
          title: 'Alerts',
          route: '/alerts',
          currentLocation: location,
        ),
        _NavItem(
          icon: Icons.approval_rounded,
          title: 'Approvals',
          route: '/approvals',
          currentLocation: location,
        ),
        _NavItem(
          icon: Icons.directions_car_rounded,
          title: 'Incoming Cars',
          route: '/incoming-cars',
          currentLocation: location,
          badge: 'LIVE',
          badgeColor: AppColors.success,
        ),

        const SizedBox(height: 16),
        _SectionLabel('PEOPLE'),
        _NavItem(
          icon: Icons.people_rounded,
          title: 'Users',
          route: '/users',
          currentLocation: location,
        ),
        _NavItem(
          icon: Icons.drive_eta_rounded,
          title: 'Drivers',
          route: '/drivers',
          currentLocation: location,
        ),
        _NavItem(
          icon: Icons.local_hospital_rounded,
          title: 'Facilities',
          route: '/facilities',
          currentLocation: location,
        ),

        const SizedBox(height: 16),
        _SectionLabel('REPORTS'),
        _NavItem(
          icon: Icons.bar_chart_rounded,
          title: 'All Reports',
          route: '/reports',
          currentLocation: location,
        ),
        _NavItem(
          icon: Icons.timeline_rounded,
          title: 'Activity',
          route: '/reports/activity',
          currentLocation: location,
          indent: true,
        ),
        _NavItem(
          icon: Icons.attach_money_rounded,
          title: 'Financial',
          route: '/reports/financial',
          currentLocation: location,
          indent: true,
        ),
        _NavItem(
          icon: Icons.speed_rounded,
          title: 'Performance',
          route: '/reports/performance',
          currentLocation: location,
          indent: true,
        ),

        const SizedBox(height: 16),
        _SectionLabel('GEOGRAPHY'),
        _NavItem(
          icon: Icons.map_rounded,
          title: 'Regions',
          route: '/geo/regions',
          currentLocation: location,
        ),
        _NavItem(
          icon: Icons.location_on_rounded,
          title: 'Districts',
          route: '/geo/districts',
          currentLocation: location,
        ),

        const SizedBox(height: 16),
        _SectionLabel('SYSTEM'),
        _NavItem(
          icon: Icons.settings_rounded,
          title: 'Settings',
          route: '/settings',
          currentLocation: location,
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 6),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: AppColors.slate600,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String route;
  final String currentLocation;
  final bool indent;
  final String? badge;
  final Color? badgeColor;

  const _NavItem({
    required this.icon,
    required this.title,
    required this.route,
    required this.currentLocation,
    this.indent = false,
    this.badge,
    this.badgeColor,
  });

  bool get _isActive =>
      currentLocation == route ||
      (route != '/dashboard' && currentLocation.startsWith(route));

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: AppRadius.sm,
          onTap: () => context.go(route),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: EdgeInsets.fromLTRB(indent ? 28 : 12, 9, 12, 9),
            decoration: BoxDecoration(
              borderRadius: AppRadius.sm,
              color: _isActive
                  ? AppColors.primary.withValues(alpha: 0.15)
                  : Colors.transparent,
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 17,
                  color:
                      _isActive ? AppColors.primaryLight : AppColors.slate500,
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.sidebarItem.copyWith(
                      color: _isActive
                          ? AppColors.sidebarTextActive
                          : AppColors.sidebarText,
                      fontWeight:
                          _isActive ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
                if (badge != null)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: (badgeColor ?? AppColors.danger)
                          .withValues(alpha: 0.15),
                      borderRadius: AppRadius.full,
                    ),
                    child: Text(
                      badge!,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: badgeColor ?? AppColors.danger,
                        letterSpacing: 0.5,
                      ),
                    ),
                  )
                else if (_isActive)
                  Container(
                    width: 4,
                    height: 4,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryLight,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}