/// Écran d'onboarding affiché au premier lancement de l'application.
///
/// Présente 3 pages swipables expliquant les fonctionnalités clés :
/// 1. Suivi de colis en temps réel
/// 2. Notifications instantanées
/// 3. Gestion simplifiée
///
/// Une fois terminé, l'état est persisté dans Hive et l'utilisateur
/// est redirigé vers l'écran d'accueil. L'onboarding ne sera plus
/// affiché lors des lancements suivants.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive/hive.dart';

import '../utils/constants.dart';

/// Données d'une page d'onboarding.
class _OnboardingPage {
  final String title;
  final String description;
  final String emoji;

  const _OnboardingPage({
    required this.title,
    required this.description,
    required this.emoji,
  });
}

/// Écran d'onboarding avec pagination horizontale.
class OnboardingScreen extends StatefulWidget {
  /// Crée une instance de [OnboardingScreen].
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  /// Contrôleur de pagination.
  final PageController _pageController = PageController();

  /// Index de la page actuellement affichée.
  int _currentPage = 0;

  /// Contenu des pages d'onboarding.
  static const List<_OnboardingPage> _pages = [
    _OnboardingPage(
      title: 'Suivez vos colis',
      description:
          'Gardez un œil sur vos expéditions en temps réel, où que vous soyez.',
      emoji: '📦',
    ),
    _OnboardingPage(
      title: 'Notifications Instantanées',
      description:
          'Recevez des alertes dès que le statut de votre colis change.',
      emoji: '🔔',
    ),
    _OnboardingPage(
      title: 'Gestion Simplifiée',
      description:
          'Retrouvez tous vos envois et historiques dans une seule application.',
      emoji: '✨',
    ),
  ];

  /// Passe à la page suivante ou termine l'onboarding.
  void _nextOrFinish() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Hive.box(HiveBoxes.prefs).put(PrefKeys.onboardingDone, true);
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Pages swipables
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) =>
                    setState(() => _currentPage = index),
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 200,
                          width: 200,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              page.emoji,
                              style: const TextStyle(fontSize: 80),
                            ),
                          ),
                        ),
                        const SizedBox(height: 48),
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          page.description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Indicateurs + bouton suivant
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Indicateurs de page
                  Row(
                    children: List.generate(
                      _pages.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 8),
                        height: 8,
                        width: _currentPage == index ? 24 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? Colors.blue
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  // Bouton suivant / terminer
                  FloatingActionButton(
                    onPressed: _nextOrFinish,
                    backgroundColor: Colors.blue,
                    elevation: 0,
                    child: Icon(
                      _currentPage == _pages.length - 1
                          ? Icons.check
                          : Icons.arrow_forward,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
