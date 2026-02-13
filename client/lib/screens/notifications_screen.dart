/// Écran de notifications en temps réel.
///
/// Affiche la liste des notifications Firestore pour le tenant/utilisateur
/// courant. Chaque notification peut être marquée comme lue en tapant dessus.
///
/// Utilise [notificationsStreamProvider] pour écouter les changements
/// Firestore en temps réel via un [StreamBuilder].
library;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../utils/status_helpers.dart';
import '../viewmodels/notification_viewmodel.dart';

/// Écran listant les notifications de l'utilisateur.
class NotificationsScreen extends ConsumerWidget {
  /// Crée une instance de [NotificationsScreen].
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Récupérer le slug et userId depuis l'état d'authentification
    const tenantSlug = 'demo';
    const userId = '1';

    final notificationsAsync = ref.watch(
      notificationsStreamProvider(
        (tenantSlug: tenantSlug, userId: userId),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: notificationsAsync.when(
        data: (notifications) {
          if (notifications.isEmpty) {
            return const Center(child: Text('Aucune notification'));
          }

          return ListView.builder(
            itemCount: notifications.length,
            itemBuilder: (context, index) {
              final notif = notifications[index];
              final bool isRead = notif['read'] == true;
              final timestamp =
                  (notif['created_at'] as Timestamp?)?.toDate();

              return ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      isRead ? Colors.grey[300] : Colors.blue,
                  child: Icon(
                    notificationIcon(notif['type'] as String?),
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                title: Text(
                  (notif['title'] as String?) ?? 'Notification',
                  style: TextStyle(
                    fontWeight:
                        isRead ? FontWeight.normal : FontWeight.bold,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text((notif['body'] as String?) ?? ''),
                    if (timestamp != null)
                      Text(
                        DateFormat.yMMMd().add_jm().format(timestamp),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                  ],
                ),
                onTap: () {
                  markNotificationAsRead(
                    tenantSlug: tenantSlug,
                    notificationId: notif['id'] as String,
                    userId: userId,
                  );
                },
              );
            },
          );
        },
        loading: () =>
            const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Erreur: $err')),
      ),
    );
  }
}
