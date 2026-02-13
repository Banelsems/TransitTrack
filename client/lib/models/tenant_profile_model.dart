/// Modèle de données représentant le profil d'un transitaire (tenant).
///
/// Chaque transitaire sur la plateforme TransitTrack possède un profil
/// public avec ses coordonnées, sa marque (logo, couleur), et ses
/// adresses d'entrepôt.
library;

/// Profil public d'un transitaire.
///
/// Utilisé pour afficher les informations du transitaire sur la page
/// de suivi et sur la page profil dédiée.
class TenantProfileModel {
  /// Identifiant unique côté serveur.
  final int id;

  /// Nom commercial du transitaire.
  final String name;

  /// Slug unique utilisé dans les URLs (ex: "express-cargo").
  final String slug;

  /// Couleur de marque au format hexadécimal (ex: "#2563EB").
  final String? brandColor;

  /// URL du logo du transitaire.
  final String? logoUrl;

  /// Description courte de l'activité du transitaire.
  final String? description;

  /// Numéro WhatsApp pour le contact client.
  final String? whatsappNumber;

  /// Adresse de l'entrepôt en Chine.
  final String? addressChina;

  /// Adresse de l'entrepôt local (pays de destination).
  final String? addressLocal;

  /// Crée une instance de [TenantProfileModel].
  const TenantProfileModel({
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

  /// Construit un [TenantProfileModel] à partir d'une map JSON.
  ///
  /// Le JSON attendu correspond au format de l'endpoint
  /// `GET /api/public/:slug/profile`.
  factory TenantProfileModel.fromJson(Map<String, dynamic> json) {
    return TenantProfileModel(
      id: json['id'] as int,
      name: json['name'] as String,
      slug: json['slug'] as String,
      brandColor: json['brand_color'] as String?,
      logoUrl: json['logo_url'] as String?,
      description: json['description'] as String?,
      whatsappNumber: json['whatsapp_number'] as String?,
      addressChina: json['address_china'] as String?,
      addressLocal: json['address_local'] as String?,
    );
  }

  /// Sérialise le modèle en map JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'brand_color': brandColor,
      'logo_url': logoUrl,
      'description': description,
      'whatsapp_number': whatsappNumber,
      'address_china': addressChina,
      'address_local': addressLocal,
    };
  }

  @override
  String toString() => 'TenantProfileModel(id: $id, name: $name, slug: $slug)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TenantProfileModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          slug == other.slug;

  @override
  int get hashCode => id.hashCode ^ slug.hashCode;
}
