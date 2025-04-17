import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/post_cubit/post_cubit.dart';
import 'package:mima_flutter/presentation/cubit/refresh_stream_cubit/refresh_stream_cubit.dart';
import 'package:mima_flutter/presentation/layouts/chat_layout.dart';
import 'package:mima_flutter/presentation/layouts/main_layout.dart';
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
import 'package:mima_flutter/presentation/screens/profile/profile_screen/profile_screen.dart';

class Routes {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();

  BuildContext get context => _rootNavigatorKey.currentContext!;

  late final GoRouter router;
  final AuthCubit authCubit;

  Routes(this.authCubit) {
    router = GoRouter(
      refreshListenable: RefreshStreamCubit(authCubit.stream),
      redirect: (context, state) {
        if ((state.matchedLocation == LoginScreen.pathName &&
                authCubit.state.value.isLoggedIn &&
                authCubit.state.value.userId.isNotEmpty) &&
            authCubit.state.status != StateStatus.loading) {
          return HomeScreen.pathName;
        } else if ((!authCubit.state.value.isLoggedIn ||
                authCubit.state.value.userId.isEmpty) &&
            authCubit.state.status != StateStatus.loading) {
          return LoginScreen.pathName;
        }

        return null;
      },
      debugLogDiagnostics: true,
      initialLocation: HomeScreen.pathName,
      navigatorKey: _rootNavigatorKey,
      errorBuilder: (_, __) => const Scaffold(),
      routes: <RouteBase>[
        GoRoute(
          path: LoginScreen.pathName,
          builder: (_, __) => const LoginScreen(),
          routes: [
            GoRoute(
              path: ForgotPasswordScreen.pathName,
              builder: (_, __) => const ForgotPasswordScreen(),
            ),
          ],
        ),
        GoRoute(
          path: RegisterScreen.pathName,
          builder: (_, __) => const RegisterScreen(),
        ),
        ShellRoute(
          builder: (_, __, child) => MainLayout(child: child),
          routes: <RouteBase>[
            GoRoute(
              path: HomeScreen.pathName,
              builder: (_, __) => BlocProvider(
                create: (_) => ListPostCubit(),
                child: const HomeScreen(),
              ),
            ),
            GoRoute(
              path: NotificationScreen.pathName,
              builder: (_, __) => const NotificationScreen(),
            ),
            GoRoute(
              path: ProfileScreen.pathName,
              builder: (_, state) {
                String userId = state.extra.toString();

                return BlocProvider(
                  create: (_) => AccountCubit(),
                  child: ProfileScreen(
                    userId: userId,
                  ),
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
          path: SearchScreen.pathName,
          builder: (_, __) => const SearchScreen(),
        ),
        ShellRoute(
          builder: (_, __, child) => ChatLayout(child: child),
          routes: [
            GoRoute(
              path: InstantMessageScreen.pathName,
              builder: (_, __) => MultiBlocProvider(
                providers: [
                  BlocProvider.value(
                    value: SocketService().listRoomCubit,
                  ),
                  BlocProvider(create: (_) => ListAccountCubit()),
                ],
                child: const InstantMessageScreen(),
              ),
            ),
            GoRoute(
              path: ContactScreen.pathName,
              builder: (_, __) => BlocProvider(
                create: (_) => ListAccountCubit(),
                child: const ContactScreen(),
              ),
            ),
          ],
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
        GoRoute(
          path: DetailChatScreen.pathName,
          builder: (context, state) {
            final bool isNonNullableMap =
                state.extra != null && state.extra is Map<String, String>;
            final String userId = isNonNullableMap
                ? (state.extra as Map<String, String>)['userId'].toString()
                : '';
            final String roomId = isNonNullableMap
                ? (state.extra as Map<String, String>)['roomId'].toString()
                : '';

            return MultiBlocProvider(
              providers: [
                BlocProvider.value(value: SocketService().chatCubit),
                BlocProvider(create: (_) => AccountCubit()),
                BlocProvider.value(value: SocketService().socketEventCubit),
              ],
              child: DetailChatScreen(
                withUserId: userId,
                roomId: roomId,
              ),
            );
          },
        ),
      ],
    );
  }
}
