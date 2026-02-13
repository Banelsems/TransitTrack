/// Modèle de données représentant un événement de suivi de colis.
///
/// Chaque colis possède une liste chronologique d'événements qui
/// retracent son parcours : création, transit, arrivée, livraison.
library;

/// Un événement dans la timeline de suivi d'un colis.
///
/// Les événements sont ordonnés par [occurredAt] (du plus récent au
/// plus ancien) et affichés dans la timeline de l'écran de suivi.
class TrackingEventModel {
  /// Identifiant unique de l'événement côté serveur.
  final int id;

  /// Code statut de l'événement (ex: "IN_TRANSIT", "DELIVERED").
  final String status;

  /// Titre lisible de l'événement (ex: "Colis en transit").
  final String? title;

  /// Description détaillée de l'événement.
  final String? description;

  /// Lieu où l'événement s'est produit (ex: "Paris, France").
  final String? location;

  /// Date et heure de l'événement.
  final DateTime occurredAt;

  /// Crée une instance de [TrackingEventModel].
  const TrackingEventModel({
    required this.id,
    required this.status,
    this.title,
    this.description,
    this.location,
    required this.occurredAt,
  });

  /// Construit un [TrackingEventModel] à partir d'une map JSON.
  ///
  /// Le champ `occurred_at` est attendu au format ISO 8601.
  factory TrackingEventModel.fromJson(Map<String, dynamic> json) {
    return TrackingEventModel(
      id: json['id'] as int,
      status: json['status'] as String,
      title: json['title'] as String?,
      description: json['description'] as String?,
      location: json['location'] as String?,
      occurredAt: DateTime.parse(json['occurred_at'] as String),
    );
  }

  /// Sérialise le modèle en map JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'status': status,
      'title': title,
      'description': description,
      'location': location,
      'occurred_at': occurredAt.toIso8601String(),
    };
  }

  @override
  String toString() =>
      'TrackingEventModel(id: $id, status: $status, at: $occurredAt)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TrackingEventModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
