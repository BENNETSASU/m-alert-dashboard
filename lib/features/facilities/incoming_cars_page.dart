// lib/features/facilities/incoming_cars_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';
import '../../widgets/layout/page_template.dart';
import '../../services/incoming_cars_provider.dart';

class IncomingCarsPage extends ConsumerWidget {
  const IncomingCarsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allCars = ref.watch(incomingCarsProvider);
    final activeCars = ref.watch(activeCarsProvider);

    final arrivedCount =
        allCars.where((c) => c.status == CarStatus.arrived).length;

    return PageTemplate(
      title: 'Incoming Cars',
      subtitle: 'Live ambulance tracking for your facility',
      body: Column(
        children: [
          // ── Summary strip ────────────────────────────────────────────
          _SummaryStrip(
            activeCount: activeCars.length,
            arrivedCount: arrivedCount,
            totalCount: allCars.length,
          ),
          const SizedBox(height: AppSpacing.lg),

          // ── Active cars ──────────────────────────────────────────────
          if (activeCars.isNotEmpty) ...[
            _SectionHeader(
              label: 'ON THE WAY',
              count: activeCars.length,
              color: AppColors.warning,
            ),
            const SizedBox(height: AppSpacing.sm),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: activeCars.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: AppSpacing.sm),
              itemBuilder: (_, i) => _CarCard(car: activeCars[i]),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],

          // ── All cars (history) ───────────────────────────────────────
          _SectionHeader(label: 'ALL TODAY', count: allCars.length),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: allCars.isEmpty
                ? EmptyState(
                    icon: Icons.directions_car_outlined,
                    title: 'No incoming cars',
                    message: 'Ambulances dispatched to this facility will appear here.',
                  )
                : ListView.separated(
                    itemCount: allCars.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (_, i) => _CarCard(car: allCars[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Summary strip ─────────────────────────────────────────────────────────────

class _SummaryStrip extends StatelessWidget {
  final int activeCount;
  final int arrivedCount;
  final int totalCount;
  const _SummaryStrip({
    required this.activeCount,
    required this.arrivedCount,
    required this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatTile(
          label: 'On the Way',
          value: '$activeCount',
          color: AppColors.warning,
          icon: Icons.directions_car_rounded,
        ),
        const SizedBox(width: AppSpacing.md),
        _StatTile(
          label: 'Arrived',
          value: '$arrivedCount',
          color: AppColors.success,
          icon: Icons.local_hospital_rounded,
        ),
        const SizedBox(width: AppSpacing.md),
        _StatTile(
          label: 'Total Today',
          value: '$totalCount',
          color: AppColors.primary,
          icon: Icons.list_alt_rounded,
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  const _StatTile({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: AppRadius.md,
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: AppRadius.sm,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: AppTextStyles.headlineS.copyWith(color: color),
                ),
                Text(label, style: AppTextStyles.bodyS),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Section header ────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String label;
  final int count;
  final Color? color;
  const _SectionHeader({required this.label, required this.count, this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 14,
          decoration: BoxDecoration(
            color: color ?? AppColors.primary,
            borderRadius: AppRadius.full,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: AppTextStyles.label.copyWith(color: AppColors.slate700),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: (color ?? AppColors.primary).withValues(alpha: 0.1),
            borderRadius: AppRadius.full,
          ),
          child: Text(
            '$count',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: color ?? AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Car card ──────────────────────────────────────────────────────────────────

class _CarCard extends ConsumerWidget {
  final IncomingCar car;
  const _CarCard({required this.car});

  Color get _statusColor {
    switch (car.status) {
      case CarStatus.onTheWay:
        return AppColors.warning;
      case CarStatus.arrived:
        return AppColors.success;
      case CarStatus.cancelled:
        return AppColors.danger;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isActive = car.status == CarStatus.onTheWay;

    return Card(
      child: InkWell(
        borderRadius: AppRadius.md,
        onTap: () => context.push('/incoming-cars/${car.id}'),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Animated status indicator ──────────────────────────
              _PulsingDot(color: _statusColor, animate: isActive),
              const SizedBox(width: 14),

              // ── Main content ───────────────────────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            car.patientName,
                            style: AppTextStyles.tableCell.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        _EtaBadge(car: car, color: _statusColor),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      car.emergencyType,
                      style: AppTextStyles.bodyS.copyWith(
                        color: AppColors.danger,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.drive_eta_rounded,
                            size: 13, color: AppColors.slate400),
                        const SizedBox(width: 4),
                        Text(
                          car.driverName,
                          style: AppTextStyles.bodyS,
                        ),
                        const SizedBox(width: 12),
                        const Icon(Icons.access_time_rounded,
                            size: 13, color: AppColors.slate400),
                        const SizedBox(width: 4),
                        Text(
                          _dispatched(car.dispatchedAt),
                          style: AppTextStyles.bodyS,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ── Arrow ──────────────────────────────────────────────
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right_rounded,
                  color: AppColors.slate400, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  String _dispatched(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    return '${diff.inHours}h ago';
  }
}

// ── ETA badge ─────────────────────────────────────────────────────────────────

class _EtaBadge extends StatelessWidget {
  final IncomingCar car;
  final Color color;
  const _EtaBadge({required this.car, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: AppRadius.full,
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        car.etaLabel,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

// ── Pulsing dot ───────────────────────────────────────────────────────────────

class _PulsingDot extends StatefulWidget {
  final Color color;
  final bool animate;
  const _PulsingDot({required this.color, required this.animate});

  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _anim = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
    if (widget.animate) _ctrl.repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.animate) {
      return Container(
        margin: const EdgeInsets.only(top: 4),
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: widget.color,
          shape: BoxShape.circle,
        ),
      );
    }
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        margin: const EdgeInsets.only(top: 4),
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: widget.color.withValues(alpha: _anim.value),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: widget.color.withValues(alpha: _anim.value * 0.5),
              blurRadius: 6,
              spreadRadius: 2,
            ),
          ],
        ),
      ),
    );
  }
}