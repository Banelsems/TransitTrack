/// Service de gestion des notifications push (FCM) et locales.
///
/// Responsable de :
/// - Demander les permissions de notification à l'utilisateur
/// - Initialiser Firebase Cloud Messaging (FCM)
/// - Afficher les notifications locales quand l'app est au premier plan
/// - Fournir le token FCM pour l'abonnement aux mises à jour de colis
///
/// Ce service est un singleton géré par Riverpod via
/// [notificationServiceProvider].
library;

import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider Riverpod pour [NotificationService].
///
/// Retourne une instance unique du service de notifications.
final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

/// Service de notifications push et locales.
///
/// Doit être initialisé une seule fois au démarrage de l'application
/// via [initialize]. Les appels suivants sont ignorés (idempotent).
class NotificationService {
  /// Instance Firebase Cloud Messaging.
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  /// Plugin de notifications locales pour affichage au premier plan.
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  /// Indique si le service a déjà été initialisé.
  bool _initialized = false;

  /// Initialise le service de notifications.
  ///
  /// - Demande les permissions push à l'utilisateur
  /// - Configure le plugin de notifications locales
  /// - Écoute les messages FCM au premier plan pour les afficher
  ///   comme notifications locales
  ///
  /// Cette méthode est idempotente : les appels après le premier
  /// sont ignorés silencieusement.
  Future<void> initialize() async {
    if (_initialized) return;

    // Demande des permissions push
    await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Configuration des notifications locales
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );

    // Écoute des messages au premier plan
    FirebaseMessaging.onMessage.listen(_showLocalNotification);

    _initialized = true;
  }

  /// Retourne le token FCM de l'appareil.
  ///
  /// Utilisé pour s'abonner aux notifications de suivi de colis
  /// via [TrackingService.subscribePush].
  ///
  /// Retourne `null` si le token n'est pas disponible (permissions
  /// refusées ou erreur Firebase).
  Future<String?> getToken() async {
    return _fcm.getToken();
  }

  /// Affiche une notification locale à partir d'un message FCM.
  ///
  /// Appelé automatiquement quand un message arrive alors que
  /// l'application est au premier plan.
  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'high_importance_channel',
          'Notifications importantes',
          importance: Importance.max,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      payload: jsonEncode(message.data),
    );
  }

  /// Callback appelé quand l'utilisateur tape sur une notification locale.
  ///
  /// Le [details.payload] contient les données du message FCM
  /// sérialisées en JSON. Peut être utilisé pour naviguer vers
  /// l'écran de suivi du colis concerné.
  void _onNotificationTap(NotificationResponse details) {
    // TODO: Implémenter la navigation via GoRouter
    // Exemple: router.go('/track/${data['tracking_number']}');
  }
}
