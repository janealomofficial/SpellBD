import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/providers.dart';
import '../../features/admin/admin_dashboard_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/register_screen.dart';
import '../../features/author/author_dashboard_screen.dart';
import '../../features/certificates/certificates_screen.dart';
import '../../features/credits/credits_screen.dart';
import '../../features/dev_tools/dev_tools_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/levels/levels_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/play/play_screen.dart';
import '../../features/progress/progress_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/shell/main_shell.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');

class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen<AuthState>(
      authStateProvider,
      (previous, next) => notifyListeners(),
    );
  }

  String? redirect(BuildContext context, GoRouterState state) {
    final authState = _ref.read(authStateProvider);

    // Still initializing SQLite active session
    if (authState.isLoading) {
      return null;
    }

    final user = authState.user;
    final path = state.matchedLocation;

    final isAuthRoute =
        path == '/login' || path == '/register' || path == '/onboarding';

    // 1. Signed-out users are strictly limited to auth screens
    if (user == null) {
      return isAuthRoute ? null : '/login';
    }

    // 2. Signed-in users hitting auth routes get dispatched to their role home
    if (isAuthRoute) {
      if (user.isAdmin) return '/admin';
      if (user.isAuthor) return '/author';
      return '/';
    }

    // 3. Admin role routing isolation
    if (user.isAdmin) {
      if (path != '/admin' && path != '/settings' && path != '/dev_tools') {
        return '/admin';
      }
      return null;
    }

    // 4. Author role routing isolation
    if (user.isAuthor) {
      if (path != '/author' && path != '/settings' && path != '/dev_tools') {
        return '/author';
      }
      return null;
    }

    // 5. Learner role routing isolation (cannot access admin or author workspaces)
    if (user.isLearner) {
      if (path == '/admin' || path == '/author') {
        return '/';
      }
      return null;
    }

    return null;
  }
}

final routerNotifierProvider = Provider<RouterNotifier>((ref) {
  return RouterNotifier(ref);
});

final routerProvider = Provider<GoRouter>((ref) {
  final notifier = ref.watch(routerNotifierProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    refreshListenable: notifier,
    redirect: notifier.redirect,
    routes: [
      // Auth Routes
      GoRoute(
        path: '/login',
        name: 'login',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const OnboardingScreen(),
      ),

      // Author Workspace Route
      GoRoute(
        path: '/author',
        name: 'author',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AuthorDashboardScreen(),
      ),

      // Admin Console Route
      GoRoute(
        path: '/admin',
        name: 'admin',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AdminDashboardScreen(),
      ),

      // Learner Feature Shell (Tabs: Home, Levels, Progress, Certificates)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShell(navigationShell: navigationShell);
        },
        branches: [
          // Tab 0: Home
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          // Tab 1: Levels
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/levels',
                name: 'levels',
                builder: (context, state) => const LevelsScreen(),
              ),
            ],
          ),
          // Tab 2: Progress
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/progress',
                name: 'progress',
                builder: (context, state) => const ProgressScreen(),
              ),
            ],
          ),
          // Tab 3: Certificates
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/certificates',
                name: 'certificates',
                builder: (context, state) => const CertificatesScreen(),
              ),
            ],
          ),
        ],
      ),

      // Play Screen (pushed on top of navigation shell)
      GoRoute(
        path: '/play',
        name: 'play',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const PlayScreen(),
      ),

      // Credits Screen
      GoRoute(
        path: '/credits',
        name: 'credits',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const CreditsScreen(),
      ),

      // Settings Screen
      GoRoute(
        path: '/settings',
        name: 'settings',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SettingsScreen(),
      ),

      // Developer Tools Screen (debug only)
      GoRoute(
        path: '/dev_tools',
        name: 'dev_tools',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const DevToolsScreen(),
      ),
    ],
  );
});

// Backward compatibility fallback for tests
GoRouter get appRouter => GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
      ],
    );
