// lib/router.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// Layout
import 'widgets/layout/admin_layout.dart';

// Auth
import 'features/auth/auth_provider.dart';
import 'features/auth/login_page.dart';

// Dashboard
import 'features/dashboard/dashboard_page.dart';

// Drivers
import 'features/drivers/drivers_page.dart';
import 'features/drivers/driver_new_page.dart';
import 'features/drivers/driver_edit_page.dart';

// Users
import 'features/users/users_page.dart';
import 'features/users/user_new_page.dart';
import 'features/users/user_edit_page.dart';

// Reports
import 'features/reports/reports_page.dart';
import 'features/reports/activity_report_page.dart';
import 'features/reports/financial_report_page.dart';
import 'features/reports/performance_report_page.dart';

// Geo
import 'features/geo/regions_page.dart';
import 'features/geo/districts_page.dart';

// Alerts
import 'features/alerts/alerts_page.dart';

// Approvals
import 'features/approvals/approvals_page.dart';

// Facilities
import 'features/facilities/facilities_page.dart';
import 'features/facilities/incoming_cars_page.dart';
import 'features/facilities/incoming_car_detail_page.dart';

// Settings
import 'features/settings/settings_page.dart';

// ─────────────────────────────────────────────────────────────────────────────

final _rootKey = GlobalKey<NavigatorState>();
final _shellKey = GlobalKey<NavigatorState>();

/// Routes that facility managers are allowed to visit.
const _facilityManagerRoutes = {
  '/dashboard',
  '/alerts',
  '/approvals',
  '/incoming-cars',
};

bool _facilityManagerCanAccess(String location) {
  if (location.startsWith('/incoming-cars')) return true;
  return _facilityManagerRoutes.any((r) => location.startsWith(r));
}

String? _authGuard(Ref ref, GoRouterState state) {
  final isAuth = ref.read(isAuthenticatedProvider);
  final user = ref.read(currentUserProvider);
  final loc = state.matchedLocation;
  final isGoingToLogin = loc == '/login';

  // Not logged in → send to login
  if (!isAuth && !isGoingToLogin) return '/login';

  // Already logged in → don't stay on login page
  if (isAuth && isGoingToLogin) {
    return user?.homeRoute ?? '/dashboard';
  }

  // Facility managers can only visit their allowed routes
  if (isAuth && user != null && user.isFacilityManager) {
    if (!_facilityManagerCanAccess(loc)) {
      return '/incoming-cars'; // bounce back to their home
    }
  }

  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/dashboard',
    redirect: (context, state) => _authGuard(ref, state),
    refreshListenable: _AuthListenable(ref),
    routes: [
      // ── Standalone (no sidebar) ───────────────────────────────────────
      GoRoute(
        path: '/login',
        builder: (_, __) => LoginPage(),
      ),

      // ── Shell (sidebar + topbar) ──────────────────────────────────────
      ShellRoute(
        navigatorKey: _shellKey,
        builder: (_, __, child) => AdminLayout(child: child),
        routes: [
          // Dashboard
          GoRoute(
            path: '/dashboard',
            builder: (_, __) => const DashboardPage(),
          ),

          // Drivers
          GoRoute(
            path: '/drivers',
            builder: (_, __) => const DriversPage(),
          ),
          GoRoute(
            path: '/drivers/new',
            builder: (_, __) => const DriverNewPage(),
          ),
          GoRoute(
            path: '/drivers/:id/edit',
            builder: (_, state) =>
                DriverEditPage(driverId: state.pathParameters['id']!),
          ),

          // Users
          GoRoute(
            path: '/users',
            builder: (_, __) => const UsersPage(),
          ),
          GoRoute(
            path: '/users/new',
            builder: (_, __) => const UserNewPage(),
          ),
          GoRoute(
            path: '/users/:id/edit',
            builder: (_, state) =>
                UserEditPage(userId: state.pathParameters['id']!),
          ),

          // Reports
          GoRoute(
            path: '/reports',
            builder: (_, __) => const ReportsPage(),
          ),
          GoRoute(
            path: '/reports/activity',
            builder: (_, __) => const ActivityReportPage(),
          ),
          GoRoute(
            path: '/reports/financial',
            builder: (_, __) => const FinancialReportPage(),
          ),
          GoRoute(
            path: '/reports/performance',
            builder: (_, __) => const PerformanceReportPage(),
          ),

          // Geo
          GoRoute(
            path: '/geo/regions',
            builder: (_, __) => const RegionsPage(),
          ),
          GoRoute(
            path: '/geo/districts',
            builder: (_, __) => const DistrictsPage(),
          ),

          // Alerts
          GoRoute(
            path: '/alerts',
            builder: (_, __) => const AlertsPage(),
          ),

          // Approvals
          GoRoute(
            path: '/approvals',
            builder: (_, __) => const ApprovalsPage(),
          ),

          // Facilities (super admin only)
          GoRoute(
            path: '/facilities',
            builder: (_, __) => const FacilitiesPage(),
          ),

          // ── Facility Manager routes ───────────────────────────────────
          GoRoute(
            path: '/incoming-cars',
            builder: (_, __) => const IncomingCarsPage(),
          ),
          GoRoute(
            path: '/incoming-cars/:id',
            builder: (_, state) => IncomingCarDetailPage(
              carId: state.pathParameters['id']!,
            ),
          ),

          // Settings
          GoRoute(
            path: '/settings',
            builder: (_, __) => const SettingsPage(),
          ),
        ],
      ),
    ],
  );
});

class _AuthListenable extends ChangeNotifier {
  _AuthListenable(Ref ref) {
    ref.listen(isAuthenticatedProvider, (_, __) => notifyListeners());
  }
}