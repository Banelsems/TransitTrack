/// Utilitaires pour la gestion des statuts de colis.
///
/// Fournit des fonctions pures pour convertir les codes statut
/// en icônes, couleurs et libellés lisibles. Ces fonctions sont
/// utilisées dans les écrans de suivi et la liste des recherches
/// récentes.
library;

import 'package:flutter/material.dart';

/// Retourne l'icône Material correspondant au [status] d'un colis.
///
/// Statuts reconnus :
/// - `DELIVERED` → check_circle
/// - `IN_TRANSIT` → local_shipping
/// - `ARRIVED` → warehouse
/// - `CANCELLED` → cancel
/// - Autre → info
///
/// Exemple :
/// ```dart
/// Icon(statusIcon('DELIVERED')); // ✓ vert
/// ```
IconData statusIcon(String status) {
  return switch (status) {
    'DELIVERED' => Icons.check_circle,
    'IN_TRANSIT' => Icons.local_shipping,
    'ARRIVED' => Icons.warehouse,
    'CANCELLED' => Icons.cancel,
    _ => Icons.info,
  };
}

/// Retourne la couleur associée au [status] d'un colis.
///
/// Utilisée pour colorer les icônes, badges et textes de statut.
///
/// Correspondances :
/// - `DELIVERED` → vert
/// - `IN_TRANSIT` → bleu
/// - `ARRIVED` → orange
/// - `CANCELLED` → rouge
/// - Autre → gris
Color statusColor(String status) {
  return switch (status) {
    'DELIVERED' => Colors.green,
    'IN_TRANSIT' => Colors.blue,
    'ARRIVED' => Colors.orange,
    'CANCELLED' => Colors.red,
    _ => Colors.grey,
  };
}

/// Retourne un libellé lisible en français pour le [status] d'un colis.
///
/// Exemple :
/// ```dart
/// statusLabel('IN_TRANSIT'); // "En transit"
/// ```
String statusLabel(String status) {
  return switch (status) {
    'CREATED' => 'Créé',
    'IN_TRANSIT' => 'En transit',
    'ARRIVED' => 'Arrivé',
    'DELIVERED' => 'Livré',
    'CANCELLED' => 'Annulé',
    _ => status,
  };
}

/// Retourne l'icône correspondant au type de notification.
///
/// Utilisé dans l'écran de notifications pour différencier
/// visuellement les types d'alertes.
IconData notificationIcon(String? type) {
  return switch (type) {
    'tracking_update' => Icons.local_shipping,
    'delivered' => Icons.check_circle,
    'payment_success' => Icons.payment,
    'alert' => Icons.warning,
    _ => Icons.notifications,
  };
}
