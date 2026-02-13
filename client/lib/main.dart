/// Point d'entrée de l'application mobile TransitTrack.
///
/// Initialise les dépendances (Hive, Firebase, notifications),
/// configure le routeur GoRouter avec l'onboarding guard, et
/// lance l'application Material Design 3.
///
/// ## Architecture MVVM
///
/// ```
/// lib/
/// ├── models/          # Modèles de données (Model)
/// ├── services/        # Services d'accès aux données et APIs
/// ├── viewmodels/      # Providers Riverpod (ViewModel)
/// ├── screens/         # Écrans complets (View)
/// ├── widgets/         # Widgets réutilisables
/// └── utils/           # Utilitaires, constantes, helpers
/// ```
///
/// ## Variables d'environnement
///
/// - `API_BASE_URL` : URL de base de l'API (défaut: `http://localhost:3333`)
///
/// ```bash
/// flutter run --dart-define=API_BASE_URL=https://api.transittrack.com
/// ```
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'screens/home_screen.dart';
import 'screens/scan_screen.dart';
import 'screens/track_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/main_screen.dart';
import 'services/notification_service.dart';
import 'utils/constants.dart';

/// Handler pour les messages FCM reçus en arrière-plan.
///
/// Doit être une fonction top-level (pas une méthode d'instance)
/// car elle est appelée dans un isolate séparé par Firebase.
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(
  RemoteMessage message,
) async {
  try {
    await Firebase.initializeApp();
  } catch (_) {
    // Firebase peut déjà être initialisé
  }
}

/// Initialise toutes les dépendances et lance l'application.
///
/// Ordre d'initialisation :
/// 1. Flutter bindings
/// 2. Hive (stockage local)
/// 3. Firebase (notifications push)
/// 4. Application Material avec Riverpod
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation du stockage local Hive
  await Hive.initFlutter();
  await Future.wait([
    Hive.openBox(HiveBoxes.trackCache),
    Hive.openBox(HiveBoxes.trackRecent),
    Hive.openBox(HiveBoxes.prefs),
    Hive.openBox(HiveBoxes.pushSubs),
  ]);

  // Initialisation Firebase (silencieuse en cas d'échec)
  try {
    await Firebase.initializeApp();
    FirebaseMessaging.onBackgroundMessage(
      _firebaseMessagingBackgroundHandler,
    );
  } catch (_) {
    // Firebase peut ne pas être configuré en dev local
  }

  runApp(const ProviderScope(child: TransitTrackApp()));
}

/// Configuration du routeur GoRouter.
///
/// Routes :
/// - `/onboarding` : Écran d'onboarding (premier lancement)
/// - `/` : Accueil (dans le shell avec bottom nav)
/// - `/scan` : Scanner QR Code
/// - `/track/:id` : Suivi d'un colis
/// - `/tenant/:slug` : Profil d'un transitaire (placeholder)
final _router = GoRouter(
  initialLocation: '/',
  redirect: (context, state) {
    final prefs = Hive.box(HiveBoxes.prefs);
    final onboardingDone = prefs.get(PrefKeys.onboardingDone) == true;
    final goingToOnboarding = state.matchedLocation == '/onboarding';

    if (!onboardingDone && !goingToOnboarding) return '/onboarding';
    if (onboardingDone && goingToOnboarding) return '/';
    return null;
  },
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => MainScreen(child: child),
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/scan',
          builder: (context, state) => const ScanScreen(),
        ),
        GoRoute(
          path: '/track/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return TrackScreen(trackingNumber: id);
          },
        ),
      ],
    ),
    GoRoute(
      path: '/tenant/:slug',
      builder: (context, state) {
        final slug = state.pathParameters['slug']!;
        return Scaffold(
          appBar: AppBar(title: Text('Transitaire: $slug')),
          body: const Center(
            child: Text('Module Profil Transitaire (À implémenter)'),
          ),
        );
      },
    ),
  ],
);

/// Widget racine de l'application TransitTrack.
///
/// Configure le thème Material Design 3 et initialise le service
/// de notifications au premier build.
class TransitTrackApp extends ConsumerWidget {
  /// Crée une instance de [TransitTrackApp].
  const TransitTrackApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Initialisation du service de notifications
    ref.read(notificationServiceProvider).initialize();

    return MaterialApp.router(
      title: 'TransitTrack',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.secondary,
        ),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
    );
  }
}
