import '../../domain/entities/package.dart';
import '../../domain/entities/tenant_profile.dart';
import 'tenant_profile_dto.dart';

class PackageDto {
  final int id;
  final String tracking_number;
  final String status;
  final String? description;
  final double? weight_kg;
  final TenantProfileDto? tenant;

  PackageDto({
    required this.id,
    required this.tracking_number,
    required this.status,
    this.description,
    this.weight_kg,
    this.tenant,
  });

  factory PackageDto.fromJson(Map<String, dynamic> json) {
    return PackageDto(
      id: json['id'],
      tracking_number: json['tracking_number'],
      status: json['status'],
      description: json['description'],
      weight_kg: (json['weight_kg'] as num?)?.toDouble(),
      tenant: json['tenant'] != null ? TenantProfileDto.fromJson(json['tenant']) : null,
    );
  }

  Package toEntity() {
    return Package(
      id: id,
      trackingNumber: tracking_number,
      status: status,
      description: description,
      weightKg: weight_kg,
      tenant: tenant?.toEntity(),
    );
  }
}
