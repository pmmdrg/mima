import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/presentation/layouts/main_layout.dart';
import 'package:mima_flutter/presentation/screens/chat/instant_message_screen/instant_message_screen.dart';
import 'package:mima_flutter/presentation/screens/home/home_screen/home_screen.dart';
import 'package:mima_flutter/presentation/screens/home/search_screen/search_screen.dart';
import 'package:mima_flutter/presentation/screens/media/view_full_image_screen/view_full_image_screen.dart';
import 'package:mima_flutter/presentation/screens/notification/notification_screen/notification_screen.dart';
import 'package:mima_flutter/presentation/screens/post/add_post_screen/add_post_screen.dart';
import 'package:mima_flutter/presentation/screens/post/saved_post_screen/saved_post_screen.dart';
import 'package:mima_flutter/presentation/screens/profile/profile_screen/profile_screen.dart';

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
          builder: (_, __, child) => MainLayout(child: child),
          routes: <RouteBase>[
            GoRoute(
              path: HomeScreen.pathName,
              builder: (_, __) => const HomeScreen(),
            ),
            GoRoute(
              path: NotificationScreen.pathName,
              builder: (_, __) => const NotificationScreen(),
            ),
            GoRoute(
              path: ProfileScreen.pathName,
              builder: (_, state) {
                String accountId = state.extra.toString();

                return ProfileScreen(
                  accountId: accountId,
                );
              },
            ),
            GoRoute(
              path: SavedPostScreen.pathName,
              builder: (_, __) => const SavedPostScreen(),
            ),
          ],
        ),
        GoRoute(
          path: InstantMessageScreen.pathName,
          builder: (_, __) => const InstantMessageScreen(),
        ),
        GoRoute(
          path: SearchScreen.pathName,
          builder: (_, __) => const SearchScreen(),
        ),
        GoRoute(
          path: AddPostScreen.pathName,
          builder: (_, __) => const AddPostScreen(),
        ),
        GoRoute(
          path: ViewFullImageScreen.pathName,
          builder: (_, state) => ViewFullImageScreen(
            imageUrl: state.extra != null ? state.extra.toString() : '',
          ),
        ),
      ],
    );
  }
}
