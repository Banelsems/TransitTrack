/// Widget réutilisable pour afficher un colis récemment recherché.
///
/// Affiche le numéro de suivi, le statut avec sa couleur, et une icône
/// de transport. Utilisé dans la section "Activités Récentes" de l'écran
/// d'accueil.
library;

import 'package:flutter/material.dart';

/// Carte représentant un colis récemment recherché.
///
/// Exemple :
/// ```dart
/// RecentShipmentCard(
///   trackingNumber: 'TRK-123456',
///   status: 'IN_TRANSIT',
///   statusColor: Colors.blue,
///   onTap: () => context.push('/track/TRK-123456'),
/// )
/// ```
class RecentShipmentCard extends StatelessWidget {
  /// Numéro de suivi affiché en gras.
  final String trackingNumber;

  /// Libellé du statut actuel du colis.
  final String status;

  /// Couleur associée au statut (vert, bleu, orange, rouge).
  final Color statusColor;

  /// Callback appelé au tap sur la carte.
  final VoidCallback? onTap;

  /// Crée une instance de [RecentShipmentCard].
  const RecentShipmentCard({
    super.key,
    required this.trackingNumber,
    required this.status,
    required this.statusColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              // Icône transport
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.local_shipping_outlined,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(width: 16),

              // Numéro de suivi + statut
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trackingNumber,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              // Chevron
              Icon(
                Icons.chevron_right,
                color: Colors.grey[400],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
