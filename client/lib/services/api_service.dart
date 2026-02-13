/// Service HTTP centralisé pour les appels à l'API TransitTrack.
///
/// Encapsule la configuration de [Dio] (base URL, timeouts, interceptors)
/// et expose un singleton via Riverpod pour injection dans les autres
/// services et viewmodels.
///
/// La base URL est configurable via la variable d'environnement
/// `API_BASE_URL` passée au build :
/// ```bash
/// flutter run --dart-define=API_BASE_URL=https://api.transittrack.com
/// ```
library;

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider Riverpod exposant l'instance [Dio] configurée.
///
/// Utilisé par [TrackingService] et [NotificationService] pour
/// effectuer les requêtes HTTP vers l'API.
final apiServiceProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: const String.fromEnvironment(
        'API_BASE_URL',
        defaultValue: 'http://localhost:3333',
      ),
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Accept': 'application/json'},
    ),
  );

  // Log des requêtes/réponses en mode debug uniquement.
  assert(() {
    dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true),
    );
    return true;
  }());

  return dio;
});
