import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../app/home_screen.dart';
import '../app/profile_screen.dart';
import '../app/settings_screen.dart';
import '../services/auth_service.dart';
import '../routes/routes_name.dart';

String redirectIfNotLoggedIn(BuildContext context, GoRouterState state) {
  if (!AuthService.isLoggedIn) return Routes.login;
  return '';
}

final appRoutes = [
  ShellRoute(
    builder: (context, state, child) {
      return Scaffold(
        body: child,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _calculateIndex(state),
          onTap: (index) {
            switch (index) {
              case 0:
                context.go(Routes.home);
                break;
              case 1:
                context.go(Routes.profile);
                break;
              case 2:
                context.go(Routes.settings);
                break;
            }
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
          ],
        ),
      );
    },
    routes: [
      GoRoute(
        path: Routes.home,
        builder: (context, state) => const HomeScreen(),
        redirect: redirectIfNotLoggedIn,
      ),
      GoRoute(
        path: Routes.profile,
        builder: (context, state) => const ProfileScreen(),
        redirect: redirectIfNotLoggedIn,
      ),
      GoRoute(
        path: Routes.settings,
        builder: (context, state) => const SettingsScreen(),
        redirect: redirectIfNotLoggedIn,
      ),
    ],
  ),
];

int _calculateIndex(GoRouterState state) {
  final location = state.uri.toString(); // <- fix here
  if (location.startsWith(Routes.home)) return 0;
  if (location.startsWith(Routes.profile)) return 1;
  if (location.startsWith(Routes.settings)) return 2;
  return 0;
}
