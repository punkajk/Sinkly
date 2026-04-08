import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/analytics/presentation/screens/analytics_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/links/presentation/screens/link_detail_screen.dart';
import '../../features/links/presentation/screens/links_screen.dart';
import '../../features/realtime/presentation/screens/realtime_screen.dart';
import '../../features/server/presentation/providers/server_provider.dart';
import '../../features/server/presentation/screens/server_list_screen.dart';
import '../../features/server/presentation/screens/server_form_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../shared/widgets/main_scaffold.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final activeServer = ref.watch(activeServerProvider);

  return GoRouter(
    initialLocation: activeServer != null ? '/links' : '/servers',
    redirect: (context, state) {
      final hasServer = ref.read(activeServerProvider) != null;
      final isServerRoute = state.matchedLocation.startsWith('/servers');

      // If no server is configured, redirect to server list
      if (!hasServer && !isServerRoute) {
        return '/servers';
      }

      return null;
    },
    routes: [
      // Server management routes
      GoRoute(
        path: '/servers',
        builder: (context, state) => const ServerListScreen(),
        routes: [
          GoRoute(
            path: 'add',
            builder: (context, state) => const ServerFormScreen(),
          ),
          GoRoute(
            path: 'edit/:id',
            builder: (context, state) => ServerFormScreen(
              serverId: state.pathParameters['id'],
            ),
          ),
        ],
      ),

      // Login route
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),

      // Main app shell with bottom navigation
      ShellRoute(
        builder: (context, state, child) => MainScaffold(child: child),
        routes: [
          GoRoute(
            path: '/links',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: LinksScreen(),
            ),
            routes: [
              GoRoute(
                path: ':slug',
                builder: (context, state) => LinkDetailScreen(
                  slug: state.pathParameters['slug']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/analytics',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AnalyticsScreen(),
            ),
          ),
          GoRoute(
            path: '/realtime',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: RealtimeScreen(),
            ),
          ),
          GoRoute(
            path: '/settings',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: SettingsScreen(),
            ),
          ),
        ],
      ),
    ],
  );
});

// Route names for navigation
class AppRoutes {
  AppRoutes._();

  static const String servers = '/servers';
  static const String addServer = '/servers/add';
  static String editServer(String id) => '/servers/edit/$id';
  static const String login = '/login';
  static const String links = '/links';
  static String linkDetail(String slug) => '/links/$slug';
  static const String analytics = '/analytics';
  static const String realtime = '/realtime';
  static const String settings = '/settings';
}
