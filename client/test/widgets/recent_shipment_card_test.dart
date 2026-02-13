import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:transittrack_client/widgets/recent_shipment_card.dart';

void main() {
  group('RecentShipmentCard', () {
    testWidgets('affiche le numéro de suivi et le statut', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: RecentShipmentCard(
              trackingNumber: 'TRK-123456',
              status: 'IN_TRANSIT',
              statusColor: Colors.blue,
            ),
          ),
        ),
      );

      expect(find.text('TRK-123456'), findsOneWidget);
      expect(find.text('IN_TRANSIT'), findsOneWidget);
    });

    testWidgets('appelle onTap au clic', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RecentShipmentCard(
              trackingNumber: 'TRK-789',
              status: 'DELIVERED',
              statusColor: Colors.green,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.text('TRK-789'));
      expect(tapped, isTrue);
    });

    testWidgets('affiche l\'icône de transport', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: RecentShipmentCard(
              trackingNumber: 'TRK-000',
              status: 'CREATED',
              statusColor: Colors.grey,
            ),
          ),
        ),
      );

      expect(
        find.byIcon(Icons.local_shipping_outlined),
        findsOneWidget,
      );
    });

    testWidgets('affiche le chevron de navigation', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: RecentShipmentCard(
              trackingNumber: 'TRK-NAV',
              status: 'ARRIVED',
              statusColor: Colors.orange,
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    });

    testWidgets('utilise la couleur de statut fournie', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: RecentShipmentCard(
              trackingNumber: 'TRK-COLOR',
              status: 'CANCELLED',
              statusColor: Colors.red,
            ),
          ),
        ),
      );

      final statusText = tester.widget<Text>(find.text('CANCELLED'));
      expect(
        (statusText.style as TextStyle).color,
        Colors.red,
      );
    });
  });
}
