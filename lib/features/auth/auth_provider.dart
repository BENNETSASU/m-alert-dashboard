// lib/features/auth/auth_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ─── User model ──────────────────────────────────────────────────────────────

class AdminUser {
  final String id;
  final String fullName;
  final String email;
  final String role;
  final String token;

  const AdminUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    required this.token,
  });

  factory AdminUser.fromJson(Map<String, dynamic> json, String token) {
    return AdminUser(
      id: json['id']?.toString() ?? '',
      fullName: json['fullName'] ?? json['name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? 'admin',
      token: token,
    );
  }

  AdminUser copyWith({
    String? id,
    String? fullName,
    String? email,
    String? role,
    String? token,
  }) {
    return AdminUser(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      role: role ?? this.role,
      token: token ?? this.token,
    );
  }

  // ── Role helpers ────────────────────────────────────────────────────────
  bool get isSuperAdmin => role == 'super_admin';
  bool get isFacilityManager => role == 'facility_manager';

  /// Where to land after login
  String get homeRoute => isFacilityManager ? '/incoming-cars' : '/dashboard';
}

// ─── Auth state ──────────────────────────────────────────────────────────────

class AuthState {
  final AdminUser? user;
  final bool isLoading;
  final String? error;

  const AuthState({this.user, this.isLoading = false, this.error});

  bool get isAuthenticated => user != null;

  AuthState copyWith({
    AdminUser? user,
    bool? isLoading,
    String? error,
    bool clearUser = false,
    bool clearError = false,
  }) {
    return AuthState(
      user: clearUser ? null : (user ?? this.user),
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Auth notifier ───────────────────────────────────────────────────────────

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    _restoreSession();
    return const AuthState();
  }

  Future<void> _restoreSession() async {
    // TODO: read token from flutter_secure_storage and validate with API
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      await Future.delayed(const Duration(milliseconds: 900));

      if (email.isEmpty || password.isEmpty) {
        state = state.copyWith(
            isLoading: false, error: 'Email and password are required');
        return false;
      }

      // ── STUB: detect role from email for development ──────────────────────
      // Replace this entire block with your real API call.
      // Your API should return the user's role in the JSON response.
      final role = email.contains('facility')
          ? 'facility_manager'
          : 'super_admin';

      final user = AdminUser(
        id: '1',
        fullName: role == 'facility_manager' ? 'Facility Manager' : 'Admin User',
        email: email,
        role: role,
        token: 'stub-jwt-token',
      );

      state = state.copyWith(isLoading: false, user: user);
      return true;
    } catch (e) {
      state = state.copyWith(
          isLoading: false, error: 'Login failed: ${e.toString()}');
      return false;
    }
  }

  Future<void> logout() async {
    // TODO: call API logout endpoint + clear secure storage
    state = const AuthState();
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }
}

// ─── Providers ───────────────────────────────────────────────────────────────

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).isAuthenticated;
});

final currentUserProvider = Provider<AdminUser?>((ref) {
  return ref.watch(authProvider).user;
});

final authLoadingProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).isLoading;
});

final authErrorProvider = Provider<String?>((ref) {
  return ref.watch(authProvider).error;
});

/// The current user's role string — safe (returns '' if not logged in)
final currentRoleProvider = Provider<String>((ref) {
  return ref.watch(currentUserProvider)?.role ?? '';
});

/// Quick boolean — true only for super_admin
final isSuperAdminProvider = Provider<bool>((ref) {
  return ref.watch(currentUserProvider)?.isSuperAdmin ?? false;
});

/// Quick boolean — true only for facility_manager
final isFacilityManagerProvider = Provider<bool>((ref) {
  return ref.watch(currentUserProvider)?.isFacilityManager ?? false;
});