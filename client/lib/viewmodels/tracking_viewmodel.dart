/// ViewModel pour le suivi de colis — pattern MVVM.
///
/// Expose des providers Riverpod qui encapsulent la logique métier
/// de suivi de colis. Les écrans (View) observent ces providers
/// pour réagir aux changements d'état sans contenir de logique métier.
///
/// Architecture MVVM :
/// - **Model** : [PackageModel], [TrackingEventModel], [TrackingResult]
/// - **ViewModel** : Ce fichier (providers Riverpod)
/// - **View** : [TrackScreen], [HomeScreen]
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/tracking_result.dart';
import '../models/tenant_profile_model.dart';
import '../services/tracking_service.dart';

/// Provider asynchrone pour le suivi d'un colis par son numéro.
///
/// Paramétré par le numéro de suivi (family provider). Retourne un
/// [TrackingResult] contenant le colis, ses événements, et un
/// indicateur de cache.
///
/// Exemple d'utilisation dans un widget :
/// ```dart
/// final trackingAsync = ref.watch(packageTrackingProvider('TRK-123'));
/// trackingAsync.when(
///   data: (result) => ...,
///   loading: () => CircularProgressIndicator(),
///   error: (err, _) => Text('Erreur: $err'),
/// );
/// ```
final packageTrackingProvider = FutureProvider.family<TrackingResult, String>(
  (ref, trackingNumber) async {
    final service = ref.watch(trackingServiceProvider);
    return service.trackPackage(trackingNumber);
  },
);

/// Provider asynchrone pour le profil d'un transitaire par son slug.
///
/// Paramétré par le slug du transitaire (family provider).
///
/// Exemple :
/// ```dart
/// final profileAsync = ref.watch(tenantProfileProvider('express-cargo'));
/// ```
final tenantProfileProvider =
    FutureProvider.family<TenantProfileModel, String>(
  (ref, slug) async {
    final service = ref.watch(trackingServiceProvider);
    return service.getTenantProfile(slug);
  },
);
