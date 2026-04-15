// lib/services/api_service.dart
import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../features/auth/auth_provider.dart';

// ─── Config ──────────────────────────────────────────────────────────────────

const _baseUrl = 'https://your-api-domain.com'; // ← replace with your domain

// ─── Response wrapper ────────────────────────────────────────────────────────

class ApiResponse<T> {
  final T? data;
  final String? error;
  final int statusCode;

  bool get ok => error == null && data != null;

  const ApiResponse({this.data, this.error, required this.statusCode});
}

// ─── API service ─────────────────────────────────────────────────────────────

class ApiService {
  final Ref _ref;
  ApiService(this._ref);

  String? get _token => _ref.read(currentUserProvider)?.token;

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        if (_token != null) 'Authorization': 'Bearer $_token',
      };

  Uri _uri(String path, [Map<String, String>? params]) {
    final uri = Uri.parse('$_baseUrl$path');
    return params != null ? uri.replace(queryParameters: params) : uri;
  }

  // ── Generic request helpers ────────────────────────────────────────────────

  Future<ApiResponse<Map<String, dynamic>>> get(String path,
      [Map<String, String>? params]) async {
    try {
      final res = await http.get(_uri(path, params), headers: _headers);
      return _parse(res);
    } catch (e) {
      return ApiResponse(error: e.toString(), statusCode: 0);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> post(
      String path, Map<String, dynamic> body) async {
    try {
      final res = await http.post(_uri(path),
          headers: _headers, body: jsonEncode(body));
      return _parse(res);
    } catch (e) {
      return ApiResponse(error: e.toString(), statusCode: 0);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> put(
      String path, Map<String, dynamic> body) async {
    try {
      final res = await http.put(_uri(path),
          headers: _headers, body: jsonEncode(body));
      return _parse(res);
    } catch (e) {
      return ApiResponse(error: e.toString(), statusCode: 0);
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> delete(String path) async {
    try {
      final res = await http.delete(_uri(path), headers: _headers);
      return _parse(res);
    } catch (e) {
      return ApiResponse(error: e.toString(), statusCode: 0);
    }
  }

  ApiResponse<Map<String, dynamic>> _parse(http.Response res) {
    try {
      final body = jsonDecode(res.body) as Map<String, dynamic>;
      if (res.statusCode >= 200 && res.statusCode < 300) {
        return ApiResponse(data: body, statusCode: res.statusCode);
      }
      final msg = body['message'] ?? body['error'] ?? 'Unknown error';
      return ApiResponse(error: msg.toString(), statusCode: res.statusCode);
    } catch (_) {
      return ApiResponse(
          error: 'Invalid response from server',
          statusCode: res.statusCode);
    }
  }

  // ── Auth ──────────────────────────────────────────────────────────────────

  Future<ApiResponse<Map<String, dynamic>>> login(
      String email, String password) {
    return post('/api/auth/login', {'email': email, 'password': password});
  }

  // ── Dashboard ─────────────────────────────────────────────────────────────

  Future<ApiResponse<Map<String, dynamic>>> getDashboard() {
    return get('/api/admin/reports/dashboard');
  }

  // ── Drivers ───────────────────────────────────────────────────────────────

  Future<ApiResponse<Map<String, dynamic>>> getDrivers(
      {int page = 1, String? search, String? status}) {
    return get('/api/admin/drivers', {
      'page': '$page',
      if (search != null) 'search': search,
      if (status != null) 'status': status,
    });
  }

  Future<ApiResponse<Map<String, dynamic>>> getDriver(String id) {
    return get('/api/admin/drivers/$id');
  }

  Future<ApiResponse<Map<String, dynamic>>> createDriver(
      Map<String, dynamic> data) {
    return post('/api/admin/drivers', data);
  }

  Future<ApiResponse<Map<String, dynamic>>> updateDriver(
      String id, Map<String, dynamic> data) {
    return put('/api/admin/drivers/$id', data);
  }

  Future<ApiResponse<Map<String, dynamic>>> deleteDriver(String id) {
    return delete('/api/admin/drivers/$id');
  }

  // ── Users ─────────────────────────────────────────────────────────────────

  Future<ApiResponse<Map<String, dynamic>>> getUsers(
      {int page = 1, String? search}) {
    return get('/api/admin/users', {
      'page': '$page',
      if (search != null) 'search': search,
    });
  }

  Future<ApiResponse<Map<String, dynamic>>> getUser(String id) {
    return get('/api/admin/users/$id');
  }

  Future<ApiResponse<Map<String, dynamic>>> createUser(
      Map<String, dynamic> data) {
    return post('/api/admin/users', data);
  }

  Future<ApiResponse<Map<String, dynamic>>> updateUser(
      String id, Map<String, dynamic> data) {
    return put('/api/admin/users/$id', data);
  }

  Future<ApiResponse<Map<String, dynamic>>> deleteUser(String id) {
    return delete('/api/admin/users/$id');
  }

  // ── Reports ───────────────────────────────────────────────────────────────

  Future<ApiResponse<Map<String, dynamic>>> getActivityReport(
      {String? from, String? to}) {
    return get('/api/admin/reports/activity', {
      if (from != null) 'from': from,
      if (to != null) 'to': to,
    });
  }

  Future<ApiResponse<Map<String, dynamic>>> getFinancialReport(
      {String? from, String? to}) {
    return get('/api/admin/reports/financial', {
      if (from != null) 'from': from,
      if (to != null) 'to': to,
    });
  }

  Future<ApiResponse<Map<String, dynamic>>> getPerformanceReport() {
    return get('/api/admin/reports/performance');
  }

  // ── Geo ───────────────────────────────────────────────────────────────────

  Future<ApiResponse<Map<String, dynamic>>> getRegions() {
    return get('/api/admin/geo/regions');
  }

  Future<ApiResponse<Map<String, dynamic>>> getDistricts(
      {String? regionId}) {
    return get('/api/admin/geo/districts',
        regionId != null ? {'regionId': regionId} : null);
  }

  // ── Alerts ────────────────────────────────────────────────────────────────

  Future<ApiResponse<Map<String, dynamic>>> getAlerts(
      {String? type, bool? unread}) {
    return get('/api/admin/alerts', {
      if (type != null) 'type': type,
      if (unread != null) 'unread': '$unread',
    });
  }

  Future<ApiResponse<Map<String, dynamic>>> markAlertRead(String id) {
    return put('/api/admin/alerts/$id/read', {});
  }

  Future<ApiResponse<Map<String, dynamic>>> markAllAlertsRead() {
    return put('/api/admin/alerts/read-all', {});
  }

  // ── Approvals ─────────────────────────────────────────────────────────────

  Future<ApiResponse<Map<String, dynamic>>> getApprovals(
      {String? status}) {
    return get('/api/admin/approvals',
        status != null ? {'status': status} : null);
  }

  Future<ApiResponse<Map<String, dynamic>>> approveRequest(String id) {
    return put('/api/admin/approvals/$id/approve', {});
  }

  Future<ApiResponse<Map<String, dynamic>>> rejectRequest(
      String id, String reason) {
    return put('/api/admin/approvals/$id/reject', {'reason': reason});
  }

  // ── Facilities ────────────────────────────────────────────────────────────

  Future<ApiResponse<Map<String, dynamic>>> getFacilities(
      {String? regionId}) {
    return get('/api/admin/facilities',
        regionId != null ? {'regionId': regionId} : null);
  }

  Future<ApiResponse<Map<String, dynamic>>> createFacility(
      Map<String, dynamic> data) {
    return post('/api/admin/facilities', data);
  }

  Future<ApiResponse<Map<String, dynamic>>> updateFacility(
      String id, Map<String, dynamic> data) {
    return put('/api/admin/facilities/$id', data);
  }
}

// ─── Provider ────────────────────────────────────────────────────────────────

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(ref);
});
