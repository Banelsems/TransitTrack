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
import 'screens/admin/admin_dashboard_screen.dart';
import 'screens/admin/package_list_screen.dart';
import 'screens/admin/payment_proofs_screen.dart';
import 'screens/admin/broadcast_screen.dart';
import 'screens/admin/bulk_scan_screen.dart';
import 'screens/admin/rates_management_screen.dart';
import 'screens/admin/logs_screen.dart';
import 'screens/admin/branding_screen.dart';
import 'screens/admin/retention_screen.dart';
import 'screens/admin/create_shipment_screen.dart';
import 'screens/admin/reviews_screen.dart';
import 'screens/admin/subscription_plans_screen.dart';
import 'screens/admin/support_screen.dart';
import 'screens/admin/advanced_config_screen.dart';
import 'screens/admin/global_settings_screen.dart';
import 'screens/admin/revenue_forecast_screen.dart';
import 'screens/admin/global_webhooks_screen.dart';
import 'screens/admin/tenants_screen.dart';
import 'screens/admin/revenue_stats_screen.dart';
import 'screens/admin/security_audit_screen.dart';
import 'screens/admin/super_admin_dashboard_screen.dart';
import 'screens/invoice_detail_screen.dart';
import 'screens/tenant_profile_screen.dart';
import 'screens/messages_screen.dart';
import 'screens/support_center_screen.dart';
import 'screens/chat_detail_screen.dart';
import 'screens/admin/system_status_screen.dart';
import 'screens/admin/team_screen.dart';
import 'screens/admin/tenant_admin_screen.dart';
import 'screens/admin/reputation_management_screen.dart';
import 'screens/admin/global_config_screen.dart';
import 'screens/driver/todays_route_screen.dart';
import 'screens/admin/manage_profile_screen.dart';
import 'screens/admin/api_management_screen.dart';
import 'screens/admin/tenant_inspector_screen.dart';
import 'screens/admin/moderation_screen.dart';
import 'screens/notifications_screen.dart';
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
    Hive.openBox('admin_auth'),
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
/// - `/admin` : Dashboard Admin (Nouveau)
final _router = GoRouter(
  initialLocation: '/admin', // Set to admin for demonstration of new screens
  redirect: (context, state) {
    // Disabled onboarding check for now to show admin screens directly
    /*
    final prefs = Hive.box(HiveBoxes.prefs);
    final onboardingDone = prefs.get(PrefKeys.onboardingDone) == true;
    final goingToOnboarding = state.matchedLocation == '/onboarding';

    if (!onboardingDone && !goingToOnboarding) return '/onboarding';
    if (onboardingDone && goingToOnboarding) return '/';
    */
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
        GoRoute(
          path: '/notifications',
          builder: (context, state) => const NotificationsScreen(),
        ),
      ],
    ),
    // Admin Routes
    GoRoute(
      path: '/admin',
      builder: (context, state) => const AdminDashboardScreen(),
      routes: [
        GoRoute(
          path: 'packages',
          builder: (context, state) => const PackageListScreen(),
        ),
        GoRoute(
          path: 'payments',
          builder: (context, state) => const PaymentProofsScreen(),
        ),
        GoRoute(
          path: 'broadcast',
          builder: (context, state) => const BroadcastScreen(),
        ),
        GoRoute(
          path: 'scan',
          builder: (context, state) => const BulkScanScreen(),
        ),
        GoRoute(
          path: 'rates',
          builder: (context, state) => const RatesManagementScreen(),
        ),
        GoRoute(
          path: 'logs',
          builder: (context, state) => const LogsScreen(),
        ),
        GoRoute(
          path: 'branding',
          builder: (context, state) => const BrandingScreen(),
        ),
        GoRoute(
          path: 'retention',
          builder: (context, state) => const RetentionScreen(),
        ),
        GoRoute(
          path: 'create-shipment',
          builder: (context, state) => const CreateShipmentScreen(),
        ),
        GoRoute(
          path: 'reviews',
          builder: (context, state) => const ReviewsScreen(),
        ),
        GoRoute(
          path: 'plans',
          builder: (context, state) => const SubscriptionPlansScreen(),
        ),
        GoRoute(
          path: 'support',
          builder: (context, state) => const SupportScreen(),
        ),
        GoRoute(
          path: 'advanced-config',
          builder: (context, state) => const AdvancedConfigScreen(),
        ),
        GoRoute(
          path: 'global-settings',
          builder: (context, state) => const GlobalSettingsScreen(),
        ),
        GoRoute(
          path: 'revenue-forecast',
          builder: (context, state) => const RevenueForecastScreen(),
        ),
        GoRoute(
          path: 'global-webhooks',
          builder: (context, state) => const GlobalWebhooksScreen(),
        ),
        GoRoute(
          path: 'tenants',
          builder: (context, state) => const TenantsScreen(),
        ),
        GoRoute(
          path: 'revenue-stats',
          builder: (context, state) => const RevenueStatsScreen(),
        ),
        GoRoute(
          path: 'security-audit',
          builder: (context, state) => const SecurityAuditScreen(),
        ),
        GoRoute(
          path: 'super-admin',
          builder: (context, state) => const SuperAdminDashboardScreen(),
        ),
        GoRoute(
          path: 'system-status',
          builder: (context, state) => const SystemStatusScreen(),
        ),
        GoRoute(
          path: 'team',
          builder: (context, state) => const TeamScreen(),
        ),
        GoRoute(
          path: 'tenant-admin',
          builder: (context, state) => const TenantAdminScreen(),
        ),
        GoRoute(
          path: 'manage-profile',
          builder: (context, state) => const ManageProfileScreen(),
        ),
        GoRoute(
          path: 'api-management',
          builder: (context, state) => const ApiManagementScreen(),
        ),
        GoRoute(
          path: 'tenant-inspector',
          builder: (context, state) => const TenantInspectorScreen(),
        ),
        GoRoute(
          path: 'moderation',
          builder: (context, state) => const ModerationScreen(),
        ),
        GoRoute(
          path: 'reputation-management',
          builder: (context, state) => const ReputationManagementScreen(),
        ),
        GoRoute(
          path: 'global-config',
          builder: (context, state) => const GlobalConfigScreen(),
        ),
      ],
    ),
    GoRoute(
      path: '/todays-route',
      builder: (context, state) => const TodaysRouteScreen(),
    ),
    GoRoute(
      path: '/chat',
      builder: (context, state) => const ChatDetailScreen(),
    ),
    GoRoute(
      path: '/invoice/:id',
      builder: (context, state) => InvoiceDetailScreen(invoiceId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/tenant-profile',
      builder: (context, state) => const TenantProfileScreen(),
    ),
    GoRoute(
      path: '/messages',
      builder: (context, state) => const MessagesScreen(),
    ),
    GoRoute(
      path: '/support-center',
      builder: (context, state) => const SupportCenterScreen(),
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
    // ref.read(notificationServiceProvider).initialize();

    return MaterialApp.router(
      title: 'TransitTrack',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.cardBackground,
        ),
        useMaterial3: true,
        fontFamily: 'Inter',
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
      ),
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
    );
  }
}
