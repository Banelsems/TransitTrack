/// Widget réutilisable pour les cartes d'action rapide.
///
/// Affiche une icône dans un cercle coloré avec un libellé en dessous.
/// Utilisé sur l'écran d'accueil pour les raccourcis (Scanner, Historique,
/// Support).
library;

import 'package:flutter/material.dart';

/// Carte d'action rapide avec icône, libellé et callback.
///
/// Exemple :
/// ```dart
/// QuickActionCard(
///   icon: Icons.qr_code_scanner,
///   label: 'Scanner',
///   color: Colors.blue,
///   onTap: () => context.push('/scan'),
/// )
/// ```
class QuickActionCard extends StatelessWidget {
  /// Icône affichée au centre de la carte.
  final IconData icon;

  /// Libellé affiché sous l'icône.
  final String label;

  /// Couleur de l'icône et du fond du cercle.
  final Color color;

  /// Callback appelé au tap sur la carte.
  final VoidCallback onTap;

  /// Crée une instance de [QuickActionCard].
  const QuickActionCard({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withAlpha(26),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
