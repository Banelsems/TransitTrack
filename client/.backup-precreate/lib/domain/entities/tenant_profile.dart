class TenantProfile {
  final int id;
  final String name;
  final String slug;
  final String? brandColor;
  final String? logoUrl;
  final String? description;
  final String? whatsappNumber;
  final String? addressChina;
  final String? addressLocal;

  TenantProfile({
    required this.id,
    required this.name,
    required this.slug,
    this.brandColor,
    this.logoUrl,
    this.description,
    this.whatsappNumber,
    this.addressChina,
    this.addressLocal,
  });
}
