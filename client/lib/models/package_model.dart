/// Modèle de données représentant un colis suivi dans TransitTrack.
///
/// Ce modèle est utilisé à travers toute l'application pour représenter
/// les informations d'un colis : numéro de suivi, statut, poids, et
/// éventuellement le profil du transitaire associé.
///
/// Exemple d'utilisation :
/// ```dart
/// final package = PackageModel.fromJson(jsonData);
/// print(package.trackingNumber); // "TRK-123456"
/// ```
library;

import 'tenant_profile_model.dart';

/// Représente un colis avec ses métadonnées de suivi.
///
/// Chaque colis est identifié par un [id] unique côté serveur et un
/// [trackingNumber] utilisé pour le suivi public. Le [status] indique
/// l'état actuel du colis (CREATED, IN_TRANSIT, ARRIVED, DELIVERED, CANCELLED).
class PackageModel {
  /// Identifiant unique du colis côté serveur.
  final int id;

  /// Numéro de suivi public (ex: "TRK-123456").
  final String trackingNumber;

  /// Statut actuel du colis.
  ///
  /// Valeurs possibles : CREATED, IN_TRANSIT, ARRIVED, DELIVERED, CANCELLED.
  final String status;

  /// Description optionnelle du contenu ou de l'expédition.
  final String? description;

  /// Poids du colis en kilogrammes, si renseigné.
  final double? weightKg;

  /// Profil du transitaire associé au colis, si disponible.
  ///
  /// Présent uniquement lors d'une recherche globale (sans slug tenant).
  final TenantProfileModel? tenant;

  /// Crée une instance de [PackageModel].
  const PackageModel({
    required this.id,
    required this.trackingNumber,
    required this.status,
    this.description,
    this.weightKg,
    this.tenant,
  });

  /// Construit un [PackageModel] à partir d'une map JSON.
  ///
  /// Le JSON attendu correspond au format renvoyé par l'API TransitTrack :
  /// ```json
  /// {
  ///   "id": 1,
  ///   "tracking_number": "TRK-123456",
  ///   "status": "IN_TRANSIT",
  ///   "description": "Électronique",
  ///   "weight_kg": 2.5,
  ///   "tenant": { ... }
  /// }
  /// ```
  factory PackageModel.fromJson(Map<String, dynamic> json) {
    return PackageModel(
      id: json['id'] as int,
      trackingNumber: json['tracking_number'] as String,
      status: json['status'] as String,
      description: json['description'] as String?,
      weightKg: (json['weight_kg'] as num?)?.toDouble(),
      tenant: json['tenant'] != null
          ? TenantProfileModel.fromJson(
              json['tenant'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  /// Sérialise le modèle en map JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tracking_number': trackingNumber,
      'status': status,
      'description': description,
      'weight_kg': weightKg,
      'tenant': tenant?.toJson(),
    };
  }

  @override
  String toString() =>
      'PackageModel(id: $id, tracking: $trackingNumber, status: $status)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PackageModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          trackingNumber == other.trackingNumber;

  @override
  int get hashCode => id.hashCode ^ trackingNumber.hashCode;
}
