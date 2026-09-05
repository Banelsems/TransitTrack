/// ViewModel pour les écrans admin — pattern MVVM avec Riverpod.
///
/// Expose des providers pour le dashboard, shipments, packages,
/// users, support tickets et system health.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/admin_api_service.dart';

/// Provider pour le résumé du dashboard admin.
final adminDashboardProvider =
    FutureProvider.autoDispose<Map<String, dynamic>>((ref) async {
  final service = ref.watch(adminApiServiceProvider);
  return service.getDashboardSummary();
});

/// Provider pour le résumé du command center.
final commandCenterProvider =
    FutureProvider.autoDispose<Map<String, dynamic>>((ref) async {
  final service = ref.watch(adminApiServiceProvider);
  return service.getCommandCenterSummary();
});

/// Provider pour la santé système.
final systemHealthProvider =
    FutureProvider.autoDispose<Map<String, dynamic>>((ref) async {
  final service = ref.watch(adminApiServiceProvider);
  return service.getSystemHealth();
});

/// Provider paginé pour la liste des shipments.
final shipmentsListProvider = FutureProvider.autoDispose
    .family<Map<String, dynamic>, Map<String, dynamic>>((ref, params) async {
  final service = ref.watch(adminApiServiceProvider);
  return service.getShipments(
    page: params['page'] as int? ?? 1,
    limit: params['limit'] as int? ?? 20,
    search: params['search'] as String?,
    status: params['status'] as String?,
    transportType: params['transport_type'] as String?,
  );
});

/// Provider pour un shipment par ID.
final shipmentDetailProvider =
    FutureProvider.autoDispose.family<Map<String, dynamic>, int>((ref, id) async {
  final service = ref.watch(adminApiServiceProvider);
  return service.getShipment(id);
});

/// Provider paginé pour la liste des packages.
final packagesListProvider = FutureProvider.autoDispose
    .family<Map<String, dynamic>, Map<String, dynamic>>((ref, params) async {
  final service = ref.watch(adminApiServiceProvider);
  return service.getPackages(
    page: params['page'] as int? ?? 1,
    limit: params['limit'] as int? ?? 20,
    search: params['search'] as String?,
    status: params['status'] as String?,
  );
});

/// Provider pour un package par ID.
final packageDetailProvider =
    FutureProvider.autoDispose.family<Map<String, dynamic>, int>((ref, id) async {
  final service = ref.watch(adminApiServiceProvider);
  return service.getPackage(id);
});

/// Provider paginé pour la liste des users/staff.
final usersListProvider = FutureProvider.autoDispose
    .family<Map<String, dynamic>, Map<String, dynamic>>((ref, params) async {
  final service = ref.watch(adminApiServiceProvider);
  return service.getUsers(
    page: params['page'] as int? ?? 1,
    limit: params['limit'] as int? ?? 20,
    search: params['search'] as String?,
    role: params['role'] as String?,
  );
});

/// Provider paginé pour les tickets support.
final supportTicketsProvider = FutureProvider.autoDispose
    .family<Map<String, dynamic>, Map<String, dynamic>>((ref, params) async {
  final service = ref.watch(adminApiServiceProvider);
  return service.getSupportTickets(
    page: params['page'] as int? ?? 1,
    limit: params['limit'] as int? ?? 20,
    status: params['status'] as String?,
  );
});

/// Provider pour un ticket support par ID.
final supportTicketDetailProvider =
    FutureProvider.autoDispose.family<Map<String, dynamic>, int>((ref, id) async {
  final service = ref.watch(adminApiServiceProvider);
  return service.getSupportTicket(id);
});
