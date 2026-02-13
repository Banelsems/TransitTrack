import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:transittrack_client/utils/status_helpers.dart';

void main() {
  group('statusIcon', () {
    test('retourne check_circle pour DELIVERED', () {
      expect(statusIcon('DELIVERED'), Icons.check_circle);
    });

    test('retourne local_shipping pour IN_TRANSIT', () {
      expect(statusIcon('IN_TRANSIT'), Icons.local_shipping);
    });

    test('retourne warehouse pour ARRIVED', () {
      expect(statusIcon('ARRIVED'), Icons.warehouse);
    });

    test('retourne cancel pour CANCELLED', () {
      expect(statusIcon('CANCELLED'), Icons.cancel);
    });

    test('retourne info pour un statut inconnu', () {
      expect(statusIcon('UNKNOWN'), Icons.info);
      expect(statusIcon(''), Icons.info);
    });
  });

  group('statusColor', () {
    test('retourne vert pour DELIVERED', () {
      expect(statusColor('DELIVERED'), Colors.green);
    });

    test('retourne bleu pour IN_TRANSIT', () {
      expect(statusColor('IN_TRANSIT'), Colors.blue);
    });

    test('retourne orange pour ARRIVED', () {
      expect(statusColor('ARRIVED'), Colors.orange);
    });

    test('retourne rouge pour CANCELLED', () {
      expect(statusColor('CANCELLED'), Colors.red);
    });

    test('retourne gris pour un statut inconnu', () {
      expect(statusColor('UNKNOWN'), Colors.grey);
      expect(statusColor(''), Colors.grey);
    });
  });

  group('statusLabel', () {
    test('retourne "Créé" pour CREATED', () {
      expect(statusLabel('CREATED'), 'Créé');
    });

    test('retourne "En transit" pour IN_TRANSIT', () {
      expect(statusLabel('IN_TRANSIT'), 'En transit');
    });

    test('retourne "Arrivé" pour ARRIVED', () {
      expect(statusLabel('ARRIVED'), 'Arrivé');
    });

    test('retourne "Livré" pour DELIVERED', () {
      expect(statusLabel('DELIVERED'), 'Livré');
    });

    test('retourne "Annulé" pour CANCELLED', () {
      expect(statusLabel('CANCELLED'), 'Annulé');
    });

    test('retourne le statut brut pour un statut inconnu', () {
      expect(statusLabel('CUSTOM_STATUS'), 'CUSTOM_STATUS');
    });
  });

  group('notificationIcon', () {
    test('retourne local_shipping pour tracking_update', () {
      expect(notificationIcon('tracking_update'), Icons.local_shipping);
    });

    test('retourne check_circle pour delivered', () {
      expect(notificationIcon('delivered'), Icons.check_circle);
    });

    test('retourne payment pour payment_success', () {
      expect(notificationIcon('payment_success'), Icons.payment);
    });

    test('retourne warning pour alert', () {
      expect(notificationIcon('alert'), Icons.warning);
    });

    test('retourne notifications pour type null', () {
      expect(notificationIcon(null), Icons.notifications);
    });

    test('retourne notifications pour type inconnu', () {
      expect(notificationIcon('unknown_type'), Icons.notifications);
    });
  });
}
