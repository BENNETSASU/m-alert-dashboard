// lib/services/incoming_cars_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ─── Model ────────────────────────────────────────────────────────────────────

enum CarStatus { onTheWay, arrived, cancelled }

class IncomingCar {
  final String id;
  final String driverName;
  final String driverPhone;
  final String patientName;
  final String emergencyType;
  final int etaMinutes;        // estimated minutes to arrival
  final CarStatus status;
  final double lat;             // driver's current latitude
  final double lng;             // driver's current longitude
  final double facilityLat;    // hospital latitude
  final double facilityLng;    // hospital longitude
  final DateTime dispatchedAt;

  const IncomingCar({
    required this.id,
    required this.driverName,
    required this.driverPhone,
    required this.patientName,
    required this.emergencyType,
    required this.etaMinutes,
    required this.status,
    required this.lat,
    required this.lng,
    required this.facilityLat,
    required this.facilityLng,
    required this.dispatchedAt,
  });

  String get statusLabel {
    switch (status) {
      case CarStatus.onTheWay:
        return 'On the way';
      case CarStatus.arrived:
        return 'Arrived';
      case CarStatus.cancelled:
        return 'Cancelled';
    }
  }

  String get etaLabel {
    if (status == CarStatus.arrived) return 'Arrived';
    if (status == CarStatus.cancelled) return 'Cancelled';
    if (etaMinutes <= 0) return 'Arriving now';
    return '$etaMinutes min away';
  }

  IncomingCar copyWith({
    String? id,
    String? driverName,
    String? driverPhone,
    String? patientName,
    String? emergencyType,
    int? etaMinutes,
    CarStatus? status,
    double? lat,
    double? lng,
    double? facilityLat,
    double? facilityLng,
    DateTime? dispatchedAt,
  }) {
    return IncomingCar(
      id: id ?? this.id,
      driverName: driverName ?? this.driverName,
      driverPhone: driverPhone ?? this.driverPhone,
      patientName: patientName ?? this.patientName,
      emergencyType: emergencyType ?? this.emergencyType,
      etaMinutes: etaMinutes ?? this.etaMinutes,
      status: status ?? this.status,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      facilityLat: facilityLat ?? this.facilityLat,
      facilityLng: facilityLng ?? this.facilityLng,
      dispatchedAt: dispatchedAt ?? this.dispatchedAt,
    );
  }
}

// ─── Stub data (replace with real API / WebSocket) ───────────────────────────

final _stubCars = [
  IncomingCar(
    id: 'car-001',
    driverName: 'Kwame Asante',
    driverPhone: '+233 24 123 4567',
    patientName: 'Ama Owusu',
    emergencyType: 'Cardiac Arrest',
    etaMinutes: 5,
    status: CarStatus.onTheWay,
    lat: 5.6505,
    lng: -0.1962,
    facilityLat: 5.6037,
    facilityLng: -0.1870,
    dispatchedAt: DateTime.now().subtract(const Duration(minutes: 10)),
  ),
  IncomingCar(
    id: 'car-002',
    driverName: 'Yaw Mensah',
    driverPhone: '+233 20 987 6543',
    patientName: 'Kofi Boateng',
    emergencyType: 'Trauma',
    etaMinutes: 12,
    status: CarStatus.onTheWay,
    lat: 5.6800,
    lng: -0.2100,
    facilityLat: 5.6037,
    facilityLng: -0.1870,
    dispatchedAt: DateTime.now().subtract(const Duration(minutes: 3)),
  ),
  IncomingCar(
    id: 'car-003',
    driverName: 'Abena Darko',
    driverPhone: '+233 27 555 1234',
    patientName: 'Efua Amoah',
    emergencyType: 'Respiratory',
    etaMinutes: 0,
    status: CarStatus.arrived,
    lat: 5.6037,
    lng: -0.1870,
    facilityLat: 5.6037,
    facilityLng: -0.1870,
    dispatchedAt: DateTime.now().subtract(const Duration(minutes: 20)),
  ),
];

// ─── State notifier ───────────────────────────────────────────────────────────

class IncomingCarsNotifier extends Notifier<List<IncomingCar>> {
  @override
  List<IncomingCar> build() {
    // TODO: replace with real API polling or WebSocket subscription
    // e.g. ref.read(apiServiceProvider).getIncomingCars()
    return _stubCars;
  }

  /// Call this when you get a real-time update from your API / socket
  void updateCar(IncomingCar updated) {
    state = [
      for (final c in state)
        if (c.id == updated.id) updated else c,
    ];
  }

  void markArrived(String carId) {
    state = [
      for (final c in state)
        if (c.id == carId)
          c.copyWith(status: CarStatus.arrived, etaMinutes: 0)
        else
          c,
    ];
  }
}

final incomingCarsProvider =
    NotifierProvider<IncomingCarsNotifier, List<IncomingCar>>(
  IncomingCarsNotifier.new,
);

/// Single car by id
final incomingCarByIdProvider = Provider.family<IncomingCar?, String>(
  (ref, id) {
    final cars = ref.watch(incomingCarsProvider);
    try {
      return cars.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  },
);

/// Only cars that are actively on the way
final activeCarsProvider = Provider<List<IncomingCar>>((ref) {
  return ref
      .watch(incomingCarsProvider)
      .where((c) => c.status == CarStatus.onTheWay)
      .toList()
    ..sort((a, b) => a.etaMinutes.compareTo(b.etaMinutes));
});