/// Écran principal avec barre de navigation inférieure.
///
/// Sert de shell pour les écrans enfants (Accueil, Suivi, Scan, Profil)
/// via [GoRouter.ShellRoute]. Gère la synchronisation entre l'onglet
/// sélectionné et la route active.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Shell principal de l'application avec [NavigationBar].
///
/// Reçoit le widget [child] de la route enfant active via GoRouter
/// et l'affiche dans le body du [Scaffold].
class MainScreen extends StatefulWidget {
  /// Widget enfant correspondant à la route active.
  final Widget child;

  /// Crée une instance de [MainScreen].
  const MainScreen({super.key, required this.child});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  /// Navigue vers la route correspondant à l'onglet sélectionné.
  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/');
      case 1:
        context.go('/track/_');
      case 2:
        context.go('/scan');
      case 3:
        // Profil — placeholder
        break;
    }
  }

  /// Calcule l'index de l'onglet sélectionné à partir de la route.
  int _calculateSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    if (location == '/scan') return 2;
    if (location.startsWith('/track')) return 1;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _calculateSelectedIndex(context),
        onDestinationSelected: (index) => _onItemTapped(index, context),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_shipping_outlined),
            selectedIcon: Icon(Icons.local_shipping),
            label: 'Suivi',
          ),
          NavigationDestination(
            icon: Icon(Icons.qr_code_scanner_outlined),
            selectedIcon: Icon(Icons.qr_code_scanner),
            label: 'Scan',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
