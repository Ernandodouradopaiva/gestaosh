import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gestaosh/features/auth/presentation/pages/login_page.dart';
import 'package:gestaosh/features/auth/presentation/pages/register_page.dart';
import 'package:gestaosh/features/home/presentation/pages/home_page.dart';
import 'package:gestaosh/features/profile/presentation/pages/profile_page.dart';
import 'package:gestaosh/features/cells/presentation/pages/cells_page.dart';
import 'package:gestaosh/features/cells/presentation/pages/cell_form_page.dart';
import 'package:gestaosh/features/sectors/presentation/pages/sectors_page.dart';
import 'package:gestaosh/features/sectors/presentation/pages/sector_form_page.dart';

class AppRouter {
  static const String loginRoute = '/login';
  static const String registerRoute = '/register';
  static const String homeRoute = '/home';
  static const String profileRoute = '/profile';
  static const String cellsRoute = '/cells';
  static const String cellCreateRoute = '/cells/create';
  static const String cellEditRoute = '/cells/:id';
  static const String sectorsRoute = '/sectors';
  static const String sectorCreateRoute = '/sectors/create';
  static const String sectorEditRoute = '/sectors/:id';

  static final GoRouter router = GoRouter(
    initialLocation: loginRoute,
    routes: <RouteBase>[
      GoRoute(
        path: loginRoute,
        builder: (BuildContext context, GoRouterState state) => const LoginPage(),
      ),
      GoRoute(
        path: registerRoute,
        builder: (BuildContext context, GoRouterState state) => const RegisterPage(),
      ),
      GoRoute(
        path: homeRoute,
        builder: (BuildContext context, GoRouterState state) => const HomePage(),
      ),
              GoRoute(
          path: profileRoute,
          builder: (BuildContext context, GoRouterState state) => const ProfilePage(),
        ),
        GoRoute(
          path: cellsRoute,
          builder: (BuildContext context, GoRouterState state) => const CellsPage(),
        ),
        GoRoute(
          path: cellCreateRoute,
          builder: (BuildContext context, GoRouterState state) => const CellFormPage(),
        ),
        GoRoute(
          path: cellEditRoute,
          builder: (BuildContext context, GoRouterState state) => const CellFormPage(),
        ),
        GoRoute(
          path: sectorsRoute,
          builder: (BuildContext context, GoRouterState state) => const SectorsPage(),
        ),
        GoRoute(
          path: sectorCreateRoute,
          builder: (BuildContext context, GoRouterState state) => const SectorFormPage(),
        ),
        GoRoute(
          path: sectorEditRoute,
          builder: (BuildContext context, GoRouterState state) => const SectorFormPage(),
        ),
    ],
    errorBuilder: (BuildContext context, GoRouterState state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              'Página não encontrada',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Erro 404',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(homeRoute),
              child: const Text('Voltar ao início'),
            ),
          ],
        ),
      ),
    ),
  );
}
