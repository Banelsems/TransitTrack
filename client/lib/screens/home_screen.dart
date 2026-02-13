/// Écran d'accueil de l'application TransitTrack.
///
/// Affiche :
/// - Un champ de recherche pour saisir un numéro de suivi
/// - Des actions rapides (Scanner QR, Historique, Support)
/// - La liste des recherches récentes avec le statut en cache
///
/// Cet écran est la destination par défaut après l'onboarding.
/// Il utilise le [TrackingService] pour accéder à l'historique
/// des recherches récentes et aux données en cache.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../services/tracking_service.dart';
import '../utils/status_helpers.dart';
import '../widgets/quick_action_card.dart';
import '../widgets/recent_shipment_card.dart';

/// Écran d'accueil principal.
///
/// Hérite de [ConsumerStatefulWidget] pour accéder aux providers
/// Riverpod et gérer le cycle de vie du [TextEditingController].
class HomeScreen extends ConsumerStatefulWidget {
  /// Crée une instance de [HomeScreen].
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  /// Contrôleur du champ de recherche.
  final _controller = TextEditingController();

  /// Liste des numéros de suivi recherchés récemment.
  List<String> _recent = [];

  @override
  void initState() {
    super.initState();
    final service = ref.read(trackingServiceProvider);
    _recent = service.getRecentSearches();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Lance la recherche de suivi pour le numéro saisi.
  void _search() {
    final trackingNumber = _controller.text.trim();
    if (trackingNumber.isNotEmpty) {
      context.push('/track/$trackingNumber');
    }
  }

  @override
  Widget build(BuildContext context) {
    final service = ref.watch(trackingServiceProvider);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          SliverAppBar.medium(
            title: const Text('TransitTrack'),
            centerTitle: false,
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () {},
              ),
              const SizedBox(width: 8),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Carte de recherche
                  _buildSearchCard(),
                  const SizedBox(height: 24),

                  // Actions rapides
                  const Text(
                    'Accès Rapide',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildQuickActions(),
                  const SizedBox(height: 24),

                  // Activités récentes
                  const Text(
                    'Activités Récentes',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildRecentList(service),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Construit la carte de recherche avec le champ de saisie.
  Widget _buildSearchCard() {
    return Card(
      elevation: 2,
      shadowColor: Colors.black.withAlpha(26),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Suivre un colis',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Numéro de suivi (ex: TRK...)',
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: _search,
                ),
              ),
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _search(),
            ),
          ],
        ),
      ),
    );
  }

  /// Construit la rangée d'actions rapides.
  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: QuickActionCard(
            icon: Icons.qr_code_scanner,
            label: 'Scanner',
            color: Colors.blue,
            onTap: () => context.push('/scan'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: QuickActionCard(
            icon: Icons.history,
            label: 'Historique',
            color: Colors.orange,
            onTap: () {},
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: QuickActionCard(
            icon: Icons.support_agent,
            label: 'Support',
            color: Colors.green,
            onTap: () {},
          ),
        ),
      ],
    );
  }

  /// Construit la liste des recherches récentes.
  Widget _buildRecentList(TrackingService service) {
    if (_recent.isEmpty) {
      return Text(
        'Aucune activité récente. '
        'Recherchez un numéro de suivi pour commencer.',
        style: TextStyle(color: Colors.grey[600], fontSize: 13),
      );
    }

    return Column(
      children: _recent.map((trackingNumber) {
        final cached = service.getCachedData(trackingNumber);
        final status = cached != null
            ? (cached['package'] as Map)['status']?.toString() ?? '—'
            : '—';

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: RecentShipmentCard(
            trackingNumber: trackingNumber,
            status: status,
            statusColor: statusColor(status),
            onTap: () => context.push('/track/$trackingNumber'),
          ),
        );
      }).toList(),
    );
  }
}
