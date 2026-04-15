// lib/features/facilities/incoming_car_detail_page.dart
//
// Uses flutter_map + Mapbox tile server — works on Flutter Web ✅
// Fetches real road route from Mapbox Directions API ✅
// Fixed: maxNativeZoom → maxZoom (flutter_map v5+) ✅

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import '../../core/theme.dart';
import '../../widgets/layout/page_template.dart';
import '../../services/incoming_cars_provider.dart';

// ── Your Mapbox PUBLIC token ──────────────────────────────────────────────────
const _mapboxPublicToken =
    ' ';

const _mapboxTileUrl =
    'https://api.mapbox.com/styles/v1/mapbox/streets-v12/tiles/256/{z}/{x}/{y}@2x'
    '?access_token=$_mapboxPublicToken';

// ─────────────────────────────────────────────────────────────────────────────

class IncomingCarDetailPage extends ConsumerWidget {
  final String carId;
  const IncomingCarDetailPage({super.key, required this.carId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final car = ref.watch(incomingCarByIdProvider(carId));

    if (car == null) {
      return Scaffold(
        body: Center(
          child: EmptyState(
            icon: Icons.directions_car_outlined,
            title: 'Car not found',
            message: 'This car record no longer exists.',
            action: TextButton(
              onPressed: () => context.go('/incoming-cars'),
              child: const Text('Go back'),
            ),
          ),
        ),
      );
    }

    final isActive = car.status == CarStatus.onTheWay;
    final statusColor = isActive ? AppColors.warning : AppColors.success;

    return Scaffold(
      backgroundColor: AppColors.pageBg,
      body: Column(
        children: [
          _DetailTopBar(car: car, statusColor: statusColor),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 800;
                if (isWide) {
                  return Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: _MapPanel(car: car),
                      ),
                      SizedBox(
                        width: 340,
                        child: _DetailPanel(
                            car: car, statusColor: statusColor),
                      ),
                    ],
                  );
                }
                return Column(
                  children: [
                    SizedBox(
                      height: 280,
                      child: _MapPanel(car: car),
                    ),
                    Expanded(
                      child: _DetailPanel(
                          car: car, statusColor: statusColor),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Route fetching — Mapbox Directions API
// ─────────────────────────────────────────────────────────────────────────────

/// Fetches the real driving route between two points from Mapbox Directions API.
/// Returns a list of LatLng points forming the road route.
/// Falls back to a straight line if the API call fails.
Future<List<LatLng>> _fetchRoute(IncomingCar car) async {
  try {
    final url = Uri.parse(
      'https://api.mapbox.com/directions/v5/mapbox/driving/'
      '${car.lng},${car.lat};${car.facilityLng},${car.facilityLat}'
      '?geometries=geojson&overview=full&access_token=$_mapboxPublicToken',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      return _straightLine(car); // fallback
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final routes = data['routes'] as List?;

    if (routes == null || routes.isEmpty) {
      return _straightLine(car);
    }

    final coords =
        routes[0]['geometry']['coordinates'] as List;

    return coords
        .map((c) => LatLng(c[1] as double, c[0] as double))
        .toList();
  } catch (_) {
    return _straightLine(car);
  }
}

List<LatLng> _straightLine(IncomingCar car) => [
      LatLng(car.lat, car.lng),
      LatLng(car.facilityLat, car.facilityLng),
    ];

// ─────────────────────────────────────────────────────────────────────────────
// Route provider (scoped to car id so it caches per car)
// ─────────────────────────────────────────────────────────────────────────────

final _routeProvider =
    FutureProvider.family<List<LatLng>, IncomingCar>((ref, car) {
  return _fetchRoute(car);
});

// ── Top bar ───────────────────────────────────────────────────────────────────

class _DetailTopBar extends StatelessWidget {
  final IncomingCar car;
  final Color statusColor;
  const _DetailTopBar({required this.car, required this.statusColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: const BoxDecoration(
        color: Colors.white,  // ✅ Fixed: color moved to decoration
        border: Border(bottom: BorderSide(color: AppColors.borderColor)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => context.go('/incoming-cars'),
            icon: const Icon(Icons.arrow_back_rounded,
                color: AppColors.slate700, size: 20),
          ),
          const SizedBox(width: 8),
          Text('Car Detail', style: AppTextStyles.headlineS),
          const SizedBox(width: 12),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: AppRadius.full,
              border: Border.all(
                  color: statusColor.withValues(alpha: 0.3)),
            ),
            child: Text(
              car.statusLabel,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: statusColor,
              ),
            ),
          ),
          const Spacer(),
          if (car.status == CarStatus.onTheWay)
            Row(
              children: [
                const Icon(Icons.timer_outlined,
                    size: 16, color: AppColors.slate500),
                const SizedBox(width: 4),
                Text(
                  car.etaLabel,
                  style: AppTextStyles.bodyM
                      .copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

// ── Map panel ─────────────────────────────────────────────────────────────────

class _MapPanel extends ConsumerWidget {
  final IncomingCar car;
  const _MapPanel({required this.car});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final driverPos = LatLng(car.lat, car.lng);
    final facilityPos = LatLng(car.facilityLat, car.facilityLng);
    final centerLat = (car.lat + car.facilityLat) / 2;
    final centerLng = (car.lng + car.facilityLng) / 2;

    // Watch the route — shows straight line while loading, real road when ready
    final routeAsync = ref.watch(_routeProvider(car));
    final routePoints = routeAsync.when(
      data: (pts) => pts,
      loading: () => _straightLine(car),   // straight line placeholder
      error: (_, __) => _straightLine(car), // fallback on error
    );

    return Stack(
      children: [
        FlutterMap(
          options: MapOptions(
            initialCenter: LatLng(centerLat, centerLng),
            initialZoom: 12,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.all,
            ),
          ),
          children: [
            // ── Mapbox Streets tile layer ──────────────────────────
            TileLayer(
              urlTemplate: _mapboxTileUrl,
              userAgentPackageName: 'com.malert.admin',
              maxZoom: 20, // ✅ Fixed: was maxNativeZoom (not valid in v5+)
            ),

            // ── Road route polyline ────────────────────────────────
            PolylineLayer(
              polylines: [
                Polyline(
                  points: routePoints,
                  strokeWidth: 4.5,
                  color: AppColors.primary.withValues(alpha: 0.8),
                  borderStrokeWidth: 1.5,
                  borderColor: Colors.white.withValues(alpha: 0.6),
                ),
              ],
            ),

            // ── Markers ───────────────────────────────────────────
            MarkerLayer(
              markers: [
                Marker(
                  point: driverPos,
                  width: 48,
                  height: 48,
                  child: _MapMarker(
                    icon: Icons.directions_car_rounded,
                    color: AppColors.warning,
                    tooltip: '${car.driverName}\n${car.etaLabel}',
                  ),
                ),
                Marker(
                  point: facilityPos,
                  width: 48,
                  height: 48,
                  child: _MapMarker(
                    icon: Icons.local_hospital_rounded,
                    color: AppColors.primary,
                    tooltip: 'Your Facility',
                  ),
                ),
              ],
            ),

            // ── Attribution (required by Mapbox ToS) ──────────────
            const RichAttributionWidget(
              attributions: [
                TextSourceAttribution('Mapbox', prependCopyright: true),
                TextSourceAttribution('OpenStreetMap contributors'),
              ],
            ),
          ],
        ),

        // ── Loading indicator while route is being fetched ────────
        if (routeAsync.isLoading)
          Positioned(
            top: 12,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: AppRadius.full,
                  boxShadow: AppShadows.card,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 12,
                      height: 12,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('Loading route...',
                        style: AppTextStyles.bodyS),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// ── Custom map marker ─────────────────────────────────────────────────────────

class _MapMarker extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String tooltip;
  const _MapMarker({
    required this.icon,
    required this.color,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2.5),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.4),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}

// ── Detail panel ──────────────────────────────────────────────────────────────

class _DetailPanel extends ConsumerWidget {
  final IncomingCar car;
  final Color statusColor;
  const _DetailPanel({required this.car, required this.statusColor});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,  // ✅ Fixed: prevents overflow
          children: [
            _DetailSection(
              title: 'Patient',
              icon: Icons.person_outline_rounded,
              children: [
                _InfoRow(label: 'Name', value: car.patientName),
                _InfoRow(
                  label: 'Emergency',
                  value: car.emergencyType,
                  valueColor: AppColors.danger,
                  bold: true,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),

            _DetailSection(
              title: 'Driver',
              icon: Icons.drive_eta_rounded,
              children: [
                _InfoRow(label: 'Name', value: car.driverName),
                _InfoRow(label: 'Phone', value: car.driverPhone),
                _InfoRow(
                  label: 'Location',
                  value:
                      '${car.lat.toStringAsFixed(4)}, ${car.lng.toStringAsFixed(4)}',
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),

            _DetailSection(
              title: 'Status',
              icon: Icons.info_outline_rounded,
              children: [
                _InfoRow(
                  label: 'Status',
                  value: car.statusLabel,
                  valueColor: statusColor,
                  bold: true,
                ),
                _InfoRow(label: 'ETA', value: car.etaLabel),
                _InfoRow(
                  label: 'Dispatched',
                  value: _fmt(car.dispatchedAt),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),

            if (car.status == CarStatus.onTheWay)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ref
                        .read(incomingCarsProvider.notifier)
                        .markArrived(car.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            '${car.patientName} marked as arrived'),
                        backgroundColor: AppColors.success,
                      ),
                    );
                    context.go('/incoming-cars');
                  },
                  icon: const Icon(Icons.check_circle_outline, size: 18),
                  label: const Text('Mark as Arrived'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.success,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _fmt(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}

// ── Shared detail sub-widgets ─────────────────────────────────────────────────

class _DetailSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;
  const _DetailSection({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 15, color: AppColors.primary),
            const SizedBox(width: 6),
            Text(
              title.toUpperCase(),
              style: AppTextStyles.label
                  .copyWith(color: AppColors.slate700),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          decoration: BoxDecoration(
            color: AppColors.slate50,
            borderRadius: AppRadius.sm,
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool bold;
  const _InfoRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(label, style: AppTextStyles.bodyS),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.bodyM.copyWith(
                color: valueColor ?? AppColors.slate800,
                fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}