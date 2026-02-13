/// Écran de suivi détaillé d'un colis.
///
/// Affiche :
/// - Le statut actuel du colis avec icône et couleur
/// - Un indicateur si les données proviennent du cache (mode hors-ligne)
/// - Les informations du transitaire avec lien vers son profil
/// - Un bouton pour activer/désactiver les notifications push
/// - La timeline chronologique des événements de suivi
///
/// Cet écran reçoit le [trackingNumber] via les paramètres de route
/// GoRouter et utilise [packageTrackingProvider] pour charger les données.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive/hive.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:intl/intl.dart';

import '../models/tracking_event_model.dart';
import '../services/tracking_service.dart';
import '../utils/constants.dart';
import '../utils/status_helpers.dart';
import '../viewmodels/tracking_viewmodel.dart';

/// Écran de suivi détaillé d'un colis identifié par [trackingNumber].
class TrackScreen extends ConsumerStatefulWidget {
  /// Numéro de suivi du colis à afficher.
  final String trackingNumber;

  /// Crée une instance de [TrackScreen].
  const TrackScreen({super.key, required this.trackingNumber});

  @override
  ConsumerState<TrackScreen> createState() => _TrackScreenState();
}

class _TrackScreenState extends ConsumerState<TrackScreen> {
  /// Indique si un abonnement/désabonnement push est en cours.
  bool _subscribing = false;

  /// Token de désabonnement push, `null` si non abonné.
  String? _unsubscribeToken;

  @override
  void initState() {
    super.initState();
    _unsubscribeToken = Hive.box(HiveBoxes.pushSubs)
        .get(widget.trackingNumber)
        ?.toString();
  }

  /// Active ou désactive les notifications push pour ce colis.
  Future<void> _toggleNotifications() async {
    if (_subscribing) return;
    setState(() => _subscribing = true);

    try {
      final service = ref.read(trackingServiceProvider);
      final existing = _unsubscribeToken;

      if (existing != null && existing.isNotEmpty) {
        // Désabonnement
        await service.unsubscribePush(widget.trackingNumber, existing);
        setState(() => _unsubscribeToken = null);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Notifications désactivées')),
          );
        }
        return;
      }

      // Abonnement
      final messaging = FirebaseMessaging.instance;
      await messaging.requestPermission();
      final pushToken = await messaging.getToken();
      if (pushToken == null || pushToken.isEmpty) {
        throw Exception('Token FCM indisponible');
      }

      final token = await service.subscribePush(
        widget.trackingNumber,
        pushToken,
      );
      setState(() => _unsubscribeToken = token);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Notifications activées')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _subscribing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final trackingAsync = ref.watch(
      packageTrackingProvider(widget.trackingNumber),
    );

    return Scaffold(
      appBar: AppBar(title: Text('Suivi: ${widget.trackingNumber}')),
      body: trackingAsync.when(
        data: (data) {
          final pkg = data.package;
          final events = data.events;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Carte statut principal
              _buildStatusCard(
                context, pkg.status, pkg.description,
                pkg.weightKg, data.fromCache,
              ),
              const SizedBox(height: 16),

              // Carte transitaire
              if (pkg.tenant != null)
                Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: pkg.tenant!.logoUrl != null
                          ? NetworkImage(pkg.tenant!.logoUrl!)
                          : null,
                      child: pkg.tenant!.logoUrl == null
                          ? Text(pkg.tenant!.name[0])
                          : null,
                    ),
                    title: Text(pkg.tenant!.name),
                    subtitle: const Text('Voir le profil du transitaire'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () =>
                        context.push('/tenant/${pkg.tenant!.slug}'),
                  ),
                ),

              const SizedBox(height: 24),
              Text(
                'Historique',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),

              // Timeline
              if (events.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text('Aucun événement pour le moment.'),
                )
              else
                ...events.map((e) => _buildEventTile(context, e)),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('Erreur: $err'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.refresh(
                  packageTrackingProvider(widget.trackingNumber),
                ),
                child: const Text('Réessayer'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Construit la carte de statut principal du colis.
  Widget _buildStatusCard(
    BuildContext context,
    String status,
    String? description,
    double? weightKg,
    bool fromCache,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (fromCache)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Chip(
                  label: const Text('Données hors ligne'),
                  backgroundColor: Colors.orange.shade100,
                ),
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 40),
                Icon(
                  statusIcon(status),
                  size: 48,
                  color: statusColor(status),
                ),
                IconButton(
                  onPressed: _subscribing ? null : _toggleNotifications,
                  icon: Icon(
                    (_unsubscribeToken != null &&
                            _unsubscribeToken!.isNotEmpty)
                        ? Icons.notifications_active
                        : Icons.notifications_none,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              statusLabel(status),
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: statusColor(status),
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(description ?? 'Pas de description'),
            if (weightKg != null) ...[
              const SizedBox(height: 8),
              Chip(label: Text('$weightKg kg')),
            ],
          ],
        ),
      ),
    );
  }

  /// Construit une tuile d'événement dans la timeline.
  Widget _buildEventTile(BuildContext context, TrackingEventModel event) {
    return ListTile(
      leading: const Icon(Icons.circle, size: 12, color: Colors.blue),
      title: Text(event.title ?? event.status),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (event.description != null) Text(event.description!),
          if (event.location != null)
            Row(
              children: [
                const Icon(
                  Icons.location_on,
                  size: 14,
                  color: Colors.grey,
                ),
                const SizedBox(width: 4),
                Text(event.location!),
              ],
            ),
        ],
      ),
      trailing: Text(
        DateFormat('dd MMM HH:mm').format(event.occurredAt),
        style: Theme.of(context).textTheme.bodySmall,
      ),
      isThreeLine: true,
    );
  }
}
