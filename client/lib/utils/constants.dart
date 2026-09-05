/// Constantes globales de l'application TransitTrack.
///
/// Centralise les valeurs de configuration, les clés de stockage local,
/// et les constantes UI utilisées à travers l'application.
library;

import 'package:flutter/material.dart';

/// Noms des boxes Hive utilisées pour le stockage local.
///
/// Ces clés sont utilisées dans [main] pour ouvrir les boxes
/// et dans les services pour y accéder.
abstract final class HiveBoxes {
  /// Cache des résultats de suivi (clé = tracking number).
  static const String trackCache = 'track_cache';

  /// Historique des recherches récentes (clé = 'items').
  static const String trackRecent = 'track_recent';

  /// Préférences utilisateur (onboarding, thème, etc.).
  static const String prefs = 'prefs';

  /// Tokens de désabonnement push (clé = tracking number).
  static const String pushSubs = 'push_subs';
}

/// Clés de préférences utilisateur stockées dans [HiveBoxes.prefs].
abstract final class PrefKeys {
  /// Indique si l'onboarding a été complété.
  static const String onboardingDone = 'onboarding_done';
}

/// Couleurs de la marque TransitTrack.
abstract final class AppColors {
  /// Couleur primaire de l'application.
  static const Color primary = Color(0xFF2563EB);

  /// Couleur secondaire (succès, confirmations).
  static const Color secondary = Color(0xFF10B981);

  /// Couleur d'erreur.
  static const Color error = Color(0xFFEF4444);

  /// Couleur d'avertissement.
  static const Color warning = Color(0xFFF59E0B);

  // --- Dark Theme Colors ---
  static const Color background = Color(0xFF0B0E14);
  static const Color cardBackground = Color(0xFF151A23);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color blueGradientStart = Color(0xFF2563EB);
  static const Color blueGradientEnd = Color(0xFF1D4ED8);
}
