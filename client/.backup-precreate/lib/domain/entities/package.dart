import 'tenant_profile.dart';

class Package {
  final int id;
  final String trackingNumber;
  final String status;
  final String? description;
  final double? weightKg;
  final TenantProfile? tenant; // Added for global search context

  Package({
    required this.id,
    required this.trackingNumber,
    required this.status,
    this.description,
    this.weightKg,
    this.tenant,
  });
}
