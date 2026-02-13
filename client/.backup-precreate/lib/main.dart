import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'presentation/screens/home/home_screen.dart';
import 'presentation/screens/scan/scan_screen.dart';
import 'presentation/screens/track/track_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

final _router = GoRouter(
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
      path: '/tenant/:slug',
      builder: (context, state) {
        final slug = state.pathParameters['slug']!;
        return Scaffold(
          appBar: AppBar(title: Text('Transitaire: $slug')),
          body: const Center(child: Text('Module Profil Transitaire (À implémenter)')),
        );
      },
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'TransitTrack Client',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}
