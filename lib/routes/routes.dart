import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_notifier.dart';
import 'package:mima_flutter/presentation/layouts/chat_layout.dart';
import 'package:mima_flutter/presentation/layouts/main_layout.dart';
import 'package:mima_flutter/presentation/screens/auth/add_account_screen.dart';
import 'package:mima_flutter/presentation/screens/auth/forgot_password_screen.dart';
import 'package:mima_flutter/presentation/screens/auth/login_screen.dart';
import 'package:mima_flutter/presentation/screens/auth/register_screen.dart';
import 'package:mima_flutter/presentation/screens/chat/contact_screen/contact_screen.dart';
import 'package:mima_flutter/presentation/screens/chat/detail_chat_screen/detail_chat_screen.dart';
import 'package:mima_flutter/presentation/screens/chat/instant_message_screen/instant_message_screen.dart';
import 'package:mima_flutter/presentation/screens/home/home_screen/home_screen.dart';
import 'package:mima_flutter/presentation/screens/home/search_screen/search_screen.dart';
import 'package:mima_flutter/presentation/screens/media/view_full_image_screen/view_full_image_screen.dart';
import 'package:mima_flutter/presentation/screens/notification/notification_screen/notification_screen.dart';
import 'package:mima_flutter/presentation/screens/post/add_post_screen/add_post_screen.dart';
import 'package:mima_flutter/presentation/screens/post/saved_post_screen/saved_post_screen.dart';
import 'package:mima_flutter/presentation/screens/profile/edit_profile_screen/edit_profile_screen.dart';
import 'package:mima_flutter/presentation/screens/profile/profile_screen/profile_screen.dart';

class Routes {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();

  BuildContext get context => _rootNavigatorKey.currentContext!;

  late final GoRouter router;
  final AuthCubit authCubit;

  Routes(this.authCubit) {
    final AuthNotifier authNotifier = AuthNotifier(authCubit);

    router = GoRouter(
      refreshListenable: authNotifier,
      redirect: (context, state) {
        if (!authNotifier.isLoggedIn &&
            state.matchedLocation != RegisterScreen.location) {
          return LoginScreen.location;
        }

        if (authNotifier.isLoggedIn &&
            state.matchedLocation == LoginScreen.location) {
          return HomeScreen.location;
        }

        return null;
      },
      debugLogDiagnostics: true,
      initialLocation: HomeScreen.location,
      navigatorKey: _rootNavigatorKey,
      errorBuilder: (_, __) => const Scaffold(),
      routes: <RouteBase>[
        GoRoute(
          path: LoginScreen.path,
          builder: (_, __) => const LoginScreen(),
          routes: [
            GoRoute(
              path: ForgotPasswordScreen.path,
              builder: (_, __) => const ForgotPasswordScreen(),
            ),
          ],
        ),
        GoRoute(
          path: RegisterScreen.path,
          builder: (_, __) => const RegisterScreen(),
          routes: [
            GoRoute(
              path: AddAccountScreen.path,
              builder: (_, __) => const AddAccountScreen(),
            ),
          ],
        ),
        ShellRoute(
          builder: (_, __, child) => MainLayout(child: child),
          routes: <RouteBase>[
            GoRoute(
              path: HomeScreen.path,
              builder: (_, __) => const HomeScreen(),
            ),
            GoRoute(
              path: NotificationScreen.path,
              builder: (_, __) => const NotificationScreen(),
            ),
            GoRoute(
              path: ProfileScreen.path,
              builder: (_, state) {
                String accountId = state.extra.toString();

                return ProfileScreen(accountId: accountId);
              },
            ),
            GoRoute(
              path: SavedPostScreen.path,
              builder: (_, __) => const SavedPostScreen(),
            ),
          ],
        ),
        GoRoute(
          path: SearchScreen.path,
          builder: (_, __) => const SearchScreen(),
        ),
        ShellRoute(
          builder: (_, __, child) => ChatLayout(child: child),
          routes: [
            GoRoute(
              path: InstantMessageScreen.path,
              builder: (_, __) => const InstantMessageScreen(),
            ),
            GoRoute(
              path: ContactScreen.path,
              builder: (_, __) => const ContactScreen(),
            ),
          ],
        ),
        GoRoute(
          path: AddPostScreen.path,
          builder: (_, __) => const AddPostScreen(),
        ),
        GoRoute(
          path: ViewFullImageScreen.path,
          builder: (_, state) => ViewFullImageScreen(
            imageUrl: state.extra != null ? state.extra.toString() : '',
          ),
        ),
        GoRoute(
          path: DetailChatScreen.path,
          builder: (_, state) {
            final String roomId =
                state.extra is String ? state.extra.toString() : '';

            return DetailChatScreen(roomId: roomId);
          },
        ),
        GoRoute(
          path: EditProfileScreen.path,
          builder: (_, __) => const EditProfileScreen(),
        ),
      ],
    );
  }
}
