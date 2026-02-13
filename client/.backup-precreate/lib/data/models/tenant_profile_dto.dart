import '../../domain/entities/tenant_profile.dart';

class TenantProfileDto {
  final int id;
  final String name;
  final String slug;
  final String? brand_color;
  final String? logo_url;
  final String? description;
  final String? whatsapp_number;
  final String? address_china;
  final String? address_local;

  TenantProfileDto({
    required this.id,
    required this.name,
    required this.slug,
    this.brand_color,
    this.logo_url,
    this.description,
    this.whatsapp_number,
    this.address_china,
    this.address_local,
  });

  factory TenantProfileDto.fromJson(Map<String, dynamic> json) {
    return TenantProfileDto(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      brand_color: json['brand_color'],
      logo_url: json['logo_url'],
      description: json['description'],
      whatsapp_number: json['whatsapp_number'],
      address_china: json['address_china'],
      address_local: json['address_local'],
    );
  }

  TenantProfile toEntity() {
    return TenantProfile(
      id: id,
      name: name,
      slug: slug,
      brandColor: brand_color,
      logoUrl: logo_url,
      description: description,
      whatsappNumber: whatsapp_number,
      addressChina: address_china,
      addressLocal: address_local,
    );
  }
}
