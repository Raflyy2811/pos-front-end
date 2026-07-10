import 'package:go_router/go_router.dart';
import 'package:pos_flutter/core/router/app_routes.dart';
import 'package:pos_flutter/core/storage/token_storage.dart';
import 'package:pos_flutter/features/auth/presentation/screens/login_screen.dart';
import 'package:pos_flutter/features/auth/presentation/screens/pin_screen.dart';
import 'package:pos_flutter/features/settings/presentation/screens/settings_screen.dart';
import 'package:pos_flutter/features/settings/presentation/screens/server_config_screen.dart';
import 'package:pos_flutter/shared/screens/main_screen.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutes.login,
  redirect: (context, state) async {
    final isLoggedIn = await TokenStorage.instance.hasTokens();
    final isOnLogin = state.matchedLocation == AppRoutes.login;
    final isOnPin = state.matchedLocation == AppRoutes.pin;

    if (!isLoggedIn && !isOnLogin && !isOnPin) {
      return AppRoutes.login;
    }
    if (isLoggedIn && isOnLogin) {
      return AppRoutes.home;
    }
    return null;
  },
  routes: [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppRoutes.pin,
      builder: (context, state) => const PinScreen(),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const MainScreen(),
      routes: [
        GoRoute(
          path: 'settings',
          builder: (context, state) => const SettingsScreen(),
          routes: [
            GoRoute(
              path: 'server',
              builder: (context, state) => const ServerConfigScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
