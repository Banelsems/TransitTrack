/// Service de suivi de colis — couche d'accès aux données.
///
/// Gère les appels API pour le suivi de colis, le cache local via Hive,
/// et l'historique des recherches récentes. Implémente un pattern
/// cache-first : en cas d'échec réseau, les données en cache sont
/// renvoyées avec l'indicateur [TrackingResult.fromCache] à `true`.
library;

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../models/package_model.dart';
import '../models/tracking_event_model.dart';
import '../models/tracking_result.dart';
import '../models/tenant_profile_model.dart';
import 'api_service.dart';

/// Provider Riverpod pour [TrackingService].
final trackingServiceProvider = Provider<TrackingService>((ref) {
  return TrackingService(ref.watch(apiServiceProvider));
});

/// Service responsable du suivi de colis et de la gestion du cache.
///
/// Fonctionnalités :
/// - Recherche d'un colis par numéro de suivi (avec fallback cache)
/// - Récupération du profil d'un transitaire
/// - Abonnement / désabonnement aux notifications push
/// - Gestion de l'historique des recherches récentes
class TrackingService {
  /// Instance Dio injectée pour les appels HTTP.
  final Dio _dio;

  /// Nombre maximum de recherches récentes conservées.
  static const int maxRecentItems = 20;

  /// Crée une instance de [TrackingService].
  ///
  /// [dio] est l'instance Dio configurée via [apiServiceProvider].
  TrackingService(this._dio);

  /// Recherche un colis par son [trackingNumber].
  ///
  /// Tente d'abord un appel réseau. En cas de succès, les données sont
  /// mises en cache dans la box Hive `track_cache` et le numéro est
  /// ajouté à l'historique récent (`track_recent`).
  ///
  /// En cas d'échec réseau, tente de récupérer les données depuis le
  /// cache local. Si aucune donnée n'est disponible, l'exception est
  /// propagée.
  ///
  /// Retourne un [TrackingResult] contenant le colis, ses événements,
  /// et un booléen indiquant si les données viennent du cache.
  Future<TrackingResult> trackPackage(String trackingNumber) async {
    try {
      final response = await _dio.get(
        '/api/public/packages/$trackingNumber',
      );
      final data = response.data as Map<String, dynamic>;

      // Mise en cache
      final cacheBox = Hive.box('track_cache');
      cacheBox.put(trackingNumber, {
        'package': data['package'],
        'events': data['events'],
        'cachedAt': DateTime.now().toIso8601String(),
      });

      // Mise à jour de l'historique récent
      _addToRecent(trackingNumber);

      final package = PackageModel.fromJson(
        data['package'] as Map<String, dynamic>,
      );
      final events = (data['events'] as List)
          .map(
            (e) =>
                TrackingEventModel.fromJson(e as Map<String, dynamic>),
          )
          .toList();

      return TrackingResult(
        package: package,
        events: events,
        fromCache: false,
      );
    } catch (e) {
      // Fallback sur le cache local
      final cacheBox = Hive.box('track_cache');
      final cached = cacheBox.get(trackingNumber);
      if (cached is Map) {
        final package = PackageModel.fromJson(
          Map<String, dynamic>.from(cached['package'] as Map),
        );
        final events = (cached['events'] as List)
            .map(
              (e) => TrackingEventModel.fromJson(
                Map<String, dynamic>.from(e as Map),
              ),
            )
            .toList();

        return TrackingResult(
          package: package,
          events: events,
          fromCache: true,
        );
      }
      rethrow;
    }
  }

  /// Récupère le profil public d'un transitaire par son [slug].
  ///
  /// Appelle `GET /api/public/:slug/profile`.
  /// Lève une exception en cas d'erreur réseau.
  Future<TenantProfileModel> getTenantProfile(String slug) async {
    final response = await _dio.get('/api/public/$slug/profile');
    return TenantProfileModel.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  /// Abonne l'appareil aux notifications push pour un colis.
  ///
  /// Envoie le [pushToken] FCM au serveur et stocke le token de
  /// désabonnement dans la box Hive `push_subs`.
  ///
  /// Retourne le token de désabonnement.
  Future<String> subscribePush(
    String trackingNumber,
    String pushToken,
  ) async {
    final response = await _dio.post(
      '/api/public/packages/$trackingNumber/subscribe',
      data: {'push_token': pushToken},
    );
    final token =
        response.data['unsubscribe_token']?.toString() ?? '';
    if (token.isEmpty) {
      throw Exception('Échec de l\'abonnement : token vide');
    }
    Hive.box('push_subs').put(trackingNumber, token);
    return token;
  }

  /// Désabonne l'appareil des notifications push pour un colis.
  ///
  /// Utilise le [unsubscribeToken] obtenu lors de l'abonnement.
  /// Supprime le token local de la box Hive `push_subs`.
  Future<void> unsubscribePush(
    String trackingNumber,
    String unsubscribeToken,
  ) async {
    await _dio.post(
      '/api/public/packages/$trackingNumber/unsubscribe',
      data: {'token': unsubscribeToken},
    );
    Hive.box('push_subs').delete(trackingNumber);
  }

  /// Retourne la liste des numéros de suivi recherchés récemment.
  ///
  /// Les éléments sont ordonnés du plus récent au plus ancien,
  /// limités à [maxRecentItems].
  List<String> getRecentSearches() {
    final recentBox = Hive.box('track_recent');
    final items = (recentBox.get('items') as List?) ?? [];
    return items.map((e) => e.toString()).toList();
  }

  /// Récupère les données en cache pour un [trackingNumber] donné.
  ///
  /// Retourne `null` si aucune donnée n'est en cache.
  Map<String, dynamic>? getCachedData(String trackingNumber) {
    final cacheBox = Hive.box('track_cache');
    final cached = cacheBox.get(trackingNumber);
    if (cached is Map) {
      return Map<String, dynamic>.from(cached);
    }
    return null;
  }

  /// Ajoute un numéro de suivi en tête de l'historique récent.
  void _addToRecent(String trackingNumber) {
    final recentBox = Hive.box('track_recent');
    final List<dynamic> current =
        (recentBox.get('items') as List?) ?? [];
    final updated = [
      trackingNumber,
      ...current.where((e) => e != trackingNumber),
    ].take(maxRecentItems).toList();
    recentBox.put('items', updated);
  }
}
