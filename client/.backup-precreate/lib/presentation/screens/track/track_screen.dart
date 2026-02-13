import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../providers/tracking_provider.dart';

class TrackScreen extends ConsumerWidget {
  final String trackingNumber;

  const TrackScreen({super.key, required this.trackingNumber});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trackingAsync = ref.watch(packageTrackingProvider(trackingNumber));

    return Scaffold(
      appBar: AppBar(title: Text('Suivi: $trackingNumber')),
      body: trackingAsync.when(
        data: (data) {
          final pkg = data.package;
          final events = data.events;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Header Status
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Icon(
                        _getStatusIcon(pkg.status),
                        size: 48,
                        color: _getStatusColor(pkg.status),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        pkg.status,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: _getStatusColor(pkg.status),
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(pkg.description ?? 'Pas de description'),
                      if (pkg.weightKg != null) ...[
                        const SizedBox(height: 8),
                        Chip(label: Text('${pkg.weightKg} kg')),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              // Tenant Info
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
                    onTap: () => context.push('/tenant/${pkg.tenant!.slug}'),
                  ),
                ),
              
              const SizedBox(height: 24),
              Text(
                'Historique',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              
              // Timeline Events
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
        error: (err, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('Erreur: ${err.toString()}'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.refresh(packageTrackingProvider(trackingNumber)),
                child: const Text('Réessayer'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEventTile(BuildContext context, dynamic event) {
    return ListTile(
      leading: const Icon(Icons.circle, size: 12, color: Colors.blue),
      title: Text(event.status),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (event.description != null) Text(event.description!),
          if (event.location != null) 
            Row(
              children: [
                const Icon(Icons.location_on, size: 14, color: Colors.grey),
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

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'DELIVERED': return Icons.check_circle;
      case 'IN_TRANSIT': return Icons.local_shipping;
      case 'ARRIVED': return Icons.warehouse;
      case 'CANCELLED': return Icons.cancel;
      default: return Icons.info;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'DELIVERED': return Colors.green;
      case 'IN_TRANSIT': return Colors.blue;
      case 'ARRIVED': return Colors.orange;
      case 'CANCELLED': return Colors.red;
      default: return Colors.grey;
    }
  }
}
