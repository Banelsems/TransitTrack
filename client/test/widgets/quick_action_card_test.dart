import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:transittrack_client/widgets/quick_action_card.dart';

void main() {
  group('QuickActionCard', () {
    testWidgets('affiche l\'icône et le libellé', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: QuickActionCard(
              icon: Icons.qr_code_scanner,
              label: 'Scanner',
              color: Colors.blue,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('Scanner'), findsOneWidget);
      expect(find.byIcon(Icons.qr_code_scanner), findsOneWidget);
    });

    testWidgets('appelle onTap au clic', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: QuickActionCard(
              icon: Icons.history,
              label: 'Historique',
              color: Colors.orange,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Historique'));
      expect(tapped, isTrue);
    });

    testWidgets('utilise la couleur fournie pour l\'icône', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: QuickActionCard(
              icon: Icons.support_agent,
              label: 'Support',
              color: Colors.green,
              onTap: () {},
            ),
          ),
        ),
      );

      final icon = tester.widget<Icon>(find.byIcon(Icons.support_agent));
      expect(icon.color, Colors.green);
    });
  });
}
