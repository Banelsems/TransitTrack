/// Service HTTP pour les appels admin authentifiés à l'API TransitTrack.
///
/// Gère le token JWT, le slug tenant, et expose des méthodes CRUD
/// pour shipments, packages, users, support, et system.
library;

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'api_service.dart';

/// Provider pour le token admin JWT.
final adminTokenProvider = StateProvider<String?>((ref) {
  final box = Hive.box('admin_auth');
  return box.get('token') as String?;
});

/// Provider pour le slug tenant courant.
final adminSlugProvider = StateProvider<String?>((ref) {
  final box = Hive.box('admin_auth');
  return box.get('slug') as String?;
});

/// Provider Riverpod exposant l'instance [AdminApiService].
final adminApiServiceProvider = Provider<AdminApiService>((ref) {
  final dio = ref.watch(apiServiceProvider);
  final token = ref.watch(adminTokenProvider);
  final slug = ref.watch(adminSlugProvider);
  return AdminApiService(dio, token: token, slug: slug);
});

/// Service admin avec authentification JWT et tenant slug.
class AdminApiService {
  final Dio _dio;
  final String? token;
  final String? slug;

  AdminApiService(this._dio, {this.token, this.slug});

  Map<String, String> get _headers => {
        if (token != null) 'Authorization': 'Bearer $token',
        if (slug != null) 'x-tenant-slug': slug!,
      };

  // ─── Auth ─────────────────────────────────────────────────────────────

  Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await _dio.post(
      '/api/admin/auth/login',
      data: {'email': email, 'password': password},
      options: Options(headers: {if (slug != null) 'x-tenant-slug': slug!}),
    );
    return res.data as Map<String, dynamic>;
  }

  // ─── Dashboard ────────────────────────────────────────────────────────

  Future<Map<String, dynamic>> getDashboardSummary() async {
    final res = await _dio.get(
      '/api/admin/dashboard/summary',
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  // ─── Shipments ────────────────────────────────────────────────────────

  Future<Map<String, dynamic>> getShipments({
    int page = 1,
    int limit = 20,
    String? search,
    String? status,
    String? transportType,
  }) async {
    final res = await _dio.get(
      '/api/admin/shipments',
      queryParameters: {
        'page': page,
        'limit': limit,
        if (search != null && search.isNotEmpty) 'search': search,
        if (status != null && status.isNotEmpty) 'status': status,
        if (transportType != null && transportType.isNotEmpty)
          'transport_type': transportType,
      },
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getShipment(int id) async {
    final res = await _dio.get(
      '/api/admin/shipments/$id',
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> createShipment(
      Map<String, dynamic> data,) async {
    final res = await _dio.post(
      '/api/admin/shipments',
      data: data,
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateShipment(
      int id, Map<String, dynamic> data,) async {
    final res = await _dio.patch(
      '/api/admin/shipments/$id',
      data: data,
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  // ─── Packages ─────────────────────────────────────────────────────────

  Future<Map<String, dynamic>> getPackages({
    int page = 1,
    int limit = 20,
    String? search,
    String? status,
  }) async {
    final res = await _dio.get(
      '/api/admin/packages',
      queryParameters: {
        'page': page,
        'limit': limit,
        if (search != null && search.isNotEmpty) 'search': search,
        if (status != null && status.isNotEmpty) 'status': status,
      },
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getPackage(int id) async {
    final res = await _dio.get(
      '/api/admin/packages/$id',
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updatePackage(
      int id, Map<String, dynamic> data,) async {
    final res = await _dio.patch(
      '/api/admin/packages/$id',
      data: data,
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  // ─── Users / Staff ────────────────────────────────────────────────────

  Future<Map<String, dynamic>> getUsers({
    int page = 1,
    int limit = 20,
    String? search,
    String? role,
  }) async {
    final res = await _dio.get(
      '/api/admin/users',
      queryParameters: {
        'page': page,
        'limit': limit,
        if (search != null && search.isNotEmpty) 'search': search,
        if (role != null && role.isNotEmpty) 'role': role,
      },
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> createUser(Map<String, dynamic> data) async {
    final res = await _dio.post(
      '/api/admin/users',
      data: data,
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  // ─── Support ──────────────────────────────────────────────────────────

  Future<Map<String, dynamic>> getSupportTickets({
    int page = 1,
    int limit = 20,
    String? status,
  }) async {
    final res = await _dio.get(
      '/api/admin/support/tickets',
      queryParameters: {
        'page': page,
        'limit': limit,
        if (status != null && status.isNotEmpty) 'status': status,
      },
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getSupportTicket(int id) async {
    final res = await _dio.get(
      '/api/admin/support/tickets/$id',
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> addTicketMessage(
      int ticketId, Map<String, dynamic> data,) async {
    final res = await _dio.post(
      '/api/admin/support/tickets/$ticketId/messages',
      data: data,
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  // ─── System ───────────────────────────────────────────────────────────

  Future<Map<String, dynamic>> getSystemHealth() async {
    final res = await _dio.get(
      '/api/admin/system/health',
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getCommandCenterSummary() async {
    final res = await _dio.get(
      '/api/admin/command-center/summary',
      options: Options(headers: _headers),
    );
    return res.data as Map<String, dynamic>;
  }
}
