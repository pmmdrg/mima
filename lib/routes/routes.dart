import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/constants/other_constants.dart';
import 'package:mima_flutter/layouts/main_layout.dart';
import 'package:mima_flutter/screens/add_post_screen/add_post_screen.dart';
import 'package:mima_flutter/screens/home_screen/home_screen.dart';
import 'package:mima_flutter/screens/instant_message_screen/instant_message_screen.dart';
import 'package:mima_flutter/screens/notification_screen/notification_screen.dart';
import 'package:mima_flutter/screens/profile_screen/profile_screen.dart';
import 'package:mima_flutter/screens/saved_post_screen/saved_post_screen.dart';
import 'package:mima_flutter/screens/search_screen/search_screen.dart';
import 'package:mima_flutter/screens/view_full_image_screen/view_full_image_screen.dart';

class Routes {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();

  BuildContext get context => _rootNavigatorKey.currentContext!;

  late final GoRouter router;

  Routes() {
    router = GoRouter(
      debugLogDiagnostics: true,
      initialLocation: HomeScreen.pathName,
      navigatorKey: _rootNavigatorKey,
      errorBuilder: (_, __) => const Scaffold(),
      routes: <RouteBase>[
        ShellRoute(
          builder: (_, __, child) {
            return MainLayout(child: child);
          },
          routes: <RouteBase>[
            GoRoute(
              path: HomeScreen.pathName,
              builder: (_, __) {
                return const HomeScreen();
              },
            ),
            GoRoute(
              path: NotificationScreen.pathName,
              builder: (_, __) {
                return const NotificationScreen();
              },
            ),
            GoRoute(
              path: ProfileScreen.pathName,
              builder: (_, state) {
                int? userId = int.tryParse(state.extra.toString());

                return ProfileScreen(
                  userId: userId ?? AppConstants.currentUserId,
                );
              },
            ),
            GoRoute(
              path: SavedPostScreen.pathName,
              builder: (_, __) {
                return const SavedPostScreen();
              },
            ),
          ],
        ),
        GoRoute(
          path: InstantMessageScreen.pathName,
          builder: (_, __) {
            return const InstantMessageScreen();
          },
        ),
        GoRoute(
          path: SearchScreen.pathName,
          builder: (_, __) {
            return const SearchScreen();
          },
        ),
        GoRoute(
          path: AddPostScreen.pathName,
          builder: (_, __) {
            return const AddPostScreen();
          },
        ),
        GoRoute(
          path: ViewFullImageScreen.pathName,
          builder: (_, state) {
            if (state.extra is String) {
              return ViewFullImageScreen(imageUrl: state.extra as String);
            }

            return const ViewFullImageScreen(
              imageUrl: '',
            );
          },
        ),
      ],
    );
  }
}
