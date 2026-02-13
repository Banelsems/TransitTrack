/// ViewModel pour les notifications — pattern MVVM.
///
/// Expose un provider Riverpod qui encapsule l'accès aux notifications
/// Firestore en temps réel. L'écran de notifications observe ce provider
/// pour afficher la liste des alertes.
library;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider pour le stream de notifications Firestore d'un tenant/user.
///
/// Paramétré par un record `(tenantSlug, userId)`.
/// Retourne un [Stream] de listes de maps représentant les notifications.
///
/// Exemple :
/// ```dart
/// final stream = ref.watch(
///   notificationsStreamProvider(('demo', 'admin')),
/// );
/// ```
final notificationsStreamProvider = StreamProvider.family<
    List<Map<String, dynamic>>, ({String tenantSlug, String userId})>(
  (ref, params) {
    final firestore = FirebaseFirestore.instance;
    return firestore
        .collection('tenants/${params.tenantSlug}/notifications')
        .where('recipient_id', whereIn: [params.userId, 'all'])
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            final data = doc.data();
            data['id'] = doc.id;
            return data;
          }).toList();
        });
  },
);

/// Marque une notification comme lue dans Firestore.
///
/// Gère deux cas :
/// - Notification individuelle : met à jour le champ `read` à `true`
/// - Notification broadcast (`recipient_id == 'all'`) : crée un document
///   dans la sous-collection `read_receipts`
Future<void> markNotificationAsRead({
  required String tenantSlug,
  required String notificationId,
  required String userId,
}) async {
  final firestore = FirebaseFirestore.instance;
  final docRef = firestore
      .collection('tenants/$tenantSlug/notifications')
      .doc(notificationId);

  final doc = await docRef.get();
  if (!doc.exists) return;

  if (doc.data()?['recipient_id'] == 'all') {
    // Notification broadcast → read receipt par utilisateur
    await docRef.collection('read_receipts').doc(userId).set({
      'read_at': FieldValue.serverTimestamp(),
    });
  } else {
    // Notification individuelle → mise à jour directe
    await docRef.update({'read': true});
  }
}
