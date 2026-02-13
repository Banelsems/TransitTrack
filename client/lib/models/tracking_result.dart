/// Modèle composite regroupant le résultat d'une recherche de suivi.
///
/// Encapsule le colis, ses événements, et un indicateur de cache
/// pour informer l'utilisateur si les données proviennent du réseau
/// ou du cache local (mode hors-ligne).
library;

import 'package_model.dart';
import 'tracking_event_model.dart';

/// Résultat d'une requête de suivi de colis.
///
/// Utilisé comme type de retour par [TrackingService.trackPackage].
class TrackingResult {
  /// Informations du colis.
  final PackageModel package;

  /// Liste chronologique des événements de suivi.
  final List<TrackingEventModel> events;

  /// Indique si les données proviennent du cache local.
  ///
  /// `true` si la requête réseau a échoué et que les données
  /// ont été récupérées depuis Hive.
  final bool fromCache;

  /// Crée une instance de [TrackingResult].
  const TrackingResult({
    required this.package,
    required this.events,
    required this.fromCache,
  });

  @override
  String toString() =>
      'TrackingResult(tracking: ${package.trackingNumber}, '
      'events: ${events.length}, fromCache: $fromCache)';
}
