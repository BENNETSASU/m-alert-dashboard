// lib/features/dashboard/dashboard_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';
import '../../services/api_service.dart';

// ─── Dashboard data provider ─────────────────────────────────────────────────

final dashboardProvider =
    FutureProvider<Map<String, dynamic>>((ref) async {
  final api = ref.read(apiServiceProvider);
  final res = await api.getDashboard();
  if (res.ok) return res.data!;
  // Return stub data if API not yet connected
  return {
    'totalTrips': 1248,
    'activeDrivers': 87,
    'pendingApprovals': 12,
    'alertsToday': 5,
    'revenue': 'GHS 84,320',
    'tripsTrend': '+8.2%',
    'driversTrend': '+3',
    'approvalsTrend': '-2',
    'alertsTrend': '+1',
  };
});

// ─── Page ─────────────────────────────────────────────────────────────────────

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashAsync = ref.watch(dashboardProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Greeting header ─────────────────────────────────────────
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Dashboard', style: AppTextStyles.headlineM),
                    const SizedBox(height: 4),
                    Text('Welcome back. Here\'s what\'s happening today.',
                        style: AppTextStyles.bodyM),
                  ],
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => ref.invalidate(dashboardProvider),
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: const Text('Refresh'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // ── KPI cards ────────────────────────────────────────────────
          dashAsync.when(
            loading: () => _KpiSkeleton(),
            error: (_, __) => _KpiSkeleton(),
            data: (data) => _KpiGrid(data: data),
          ),
          const SizedBox(height: AppSpacing.lg),

          // ── Quick actions ────────────────────────────────────────────
          Text('Quick Actions', style: AppTextStyles.headlineS),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              _QuickAction(
                icon: Icons.person_add_rounded,
                label: 'Add Driver',
                onTap: () => context.go('/drivers/new'),
              ),
              const SizedBox(width: AppSpacing.sm),
              _QuickAction(
                icon: Icons.people_rounded,
                label: 'Add User',
                onTap: () => context.go('/users/new'),
              ),
              const SizedBox(width: AppSpacing.sm),
              _QuickAction(
                icon: Icons.approval_rounded,
                label: 'Approvals',
                onTap: () => context.go('/approvals'),
              ),
              const SizedBox(width: AppSpacing.sm),
              _QuickAction(
                icon: Icons.bar_chart_rounded,
                label: 'Reports',
                onTap: () => context.go('/reports'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // ── Bottom row: recent alerts + top drivers ──────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: _RecentAlerts()),
              const SizedBox(width: AppSpacing.md),
              Expanded(flex: 2, child: _TopDrivers()),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── KPI Grid ────────────────────────────────────────────────────────────────

class _KpiGrid extends StatelessWidget {
  final Map<String, dynamic> data;
  const _KpiGrid({required this.data});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 4,
      mainAxisSpacing: AppSpacing.md,
      crossAxisSpacing: AppSpacing.md,
      childAspectRatio: 1.7,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _KpiCard(
          title: 'Total Trips',
          value: '${data['totalTrips'] ?? 0}',
          trend: data['tripsTrend'] ?? '',
          icon: Icons.directions_car_rounded,
          color: AppColors.primary,
          onTap: () {},
        ),
        _KpiCard(
          title: 'Active Drivers',
          value: '${data['activeDrivers'] ?? 0}',
          trend: data['driversTrend'] ?? '',
          icon: Icons.drive_eta_rounded,
          color: AppColors.success,
          onTap: () {},
        ),
        _KpiCard(
          title: 'Pending Approvals',
          value: '${data['pendingApprovals'] ?? 0}',
          trend: data['approvalsTrend'] ?? '',
          icon: Icons.pending_actions_rounded,
          color: AppColors.warning,
          onTap: () {},
        ),
        _KpiCard(
          title: 'Alerts Today',
          value: '${data['alertsToday'] ?? 0}',
          trend: data['alertsTrend'] ?? '',
          icon: Icons.notifications_active_rounded,
          color: AppColors.danger,
          onTap: () {},
        ),
      ],
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String trend;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.trend,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  bool get _isPositive =>
      trend.startsWith('+') || trend.isEmpty;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.md,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.1),
                      borderRadius: AppRadius.md,
                    ),
                    child: Icon(icon, color: color, size: 18),
                  ),
                  const Spacer(),
                  if (trend.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: _isPositive
                            ? AppColors.successLight
                            : AppColors.dangerLight,
                        borderRadius: AppRadius.full,
                      ),
                      child: Text(
                        trend,
                        style: AppTextStyles.bodyS.copyWith(
                          color: _isPositive
                              ? AppColors.success
                              : AppColors.danger,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
              const Spacer(),
              Text(value,
                  style: AppTextStyles.headlineM.copyWith(color: color)),
              const SizedBox(height: 2),
              Text(title, style: AppTextStyles.bodyS),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── KPI Skeleton loader ──────────────────────────────────────────────────────

class _KpiSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 4,
      mainAxisSpacing: AppSpacing.md,
      crossAxisSpacing: AppSpacing.md,
      childAspectRatio: 1.7,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: List.generate(
        4,
        (_) => Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Shimmer(width: 36, height: 36, radius: 10),
                const Spacer(),
                _Shimmer(width: 60, height: 24),
                const SizedBox(height: 6),
                _Shimmer(width: 100, height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Shimmer extends StatelessWidget {
  final double width;
  final double height;
  final double radius;
  const _Shimmer(
      {required this.width, required this.height, this.radius = 4});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.slate200,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

// ─── Quick action button ─────────────────────────────────────────────────────

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _QuickAction(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.md,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 18, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(label,
                    style: AppTextStyles.bodyM.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Recent alerts panel ──────────────────────────────────────────────────────

class _RecentAlerts extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final alerts = [
      ('Driver unresponsive 30+ min', 'critical', '2 min ago'),
      ('Trip #1042 delayed', 'warning', '15 min ago'),
      ('New driver registration', 'info', '1 hr ago'),
      ('Facility capacity at 90%', 'warning', '2 hr ago'),
    ];

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg, AppSpacing.md, AppSpacing.md, AppSpacing.sm),
            child: Row(
              children: [
                Text('Recent Alerts', style: AppTextStyles.headlineS),
                const Spacer(),
                TextButton(
                  onPressed: () => context.go('/alerts'),
                  child: const Text('View All'),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ...alerts.map((a) => _AlertRow(
              title: a.$1, type: a.$2, time: a.$3)),
        ],
      ),
    );
  }
}

class _AlertRow extends StatelessWidget {
  final String title;
  final String type;
  final String time;
  const _AlertRow(
      {required this.title, required this.type, required this.time});

  @override
  Widget build(BuildContext context) {
    final color = type == 'critical'
        ? AppColors.danger
        : type == 'warning'
            ? AppColors.warning
            : AppColors.info;
    final icon = type == 'critical'
        ? Icons.error_rounded
        : type == 'warning'
            ? Icons.warning_rounded
            : Icons.info_rounded;

    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(title,
                style: AppTextStyles.tableCell,
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
          ),
          Text(time, style: AppTextStyles.bodyS),
        ],
      ),
    );
  }
}

// ─── Top drivers panel ────────────────────────────────────────────────────────

class _TopDrivers extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final drivers = [
      ('Kwame Mensah', 4.9, 142),
      ('Ama Owusu', 4.8, 138),
      ('Kofi Asante', 4.8, 131),
      ('Abena Boateng', 4.7, 127),
    ];

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg, AppSpacing.md, AppSpacing.md, AppSpacing.sm),
            child: Row(
              children: [
                Text('Top Drivers', style: AppTextStyles.headlineS),
                const Spacer(),
                TextButton(
                  onPressed: () => context.go('/drivers'),
                  child: const Text('View All'),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ...drivers.asMap().entries.map((e) => _DriverRow(
              rank: e.key + 1,
              name: e.value.$1,
              rating: e.value.$2,
              trips: e.value.$3)),
        ],
      ),
    );
  }
}

class _DriverRow extends StatelessWidget {
  final int rank;
  final String name;
  final double rating;
  final int trips;
  const _DriverRow(
      {required this.rank,
      required this.name,
      required this.rating,
      required this.trips});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
      child: Row(
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: rank == 1
                  ? AppColors.warning.withValues(alpha: 0.15)
                  : AppColors.slate100,
              borderRadius: AppRadius.full,
            ),
            child: Center(
              child: Text('$rank',
                  style: AppTextStyles.bodyS.copyWith(
                      fontWeight: FontWeight.bold,
                      color: rank == 1
                          ? AppColors.warning
                          : AppColors.slate600)),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(name, style: AppTextStyles.tableCell)),
          Row(
            children: [
              const Icon(Icons.star_rounded,
                  size: 12, color: AppColors.warning),
              const SizedBox(width: 2),
              Text('$rating',
                  style: AppTextStyles.bodyS.copyWith(
                      fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(width: AppSpacing.sm),
          Text('$trips trips', style: AppTextStyles.bodyS),
        ],
      ),
    );
  }
}
