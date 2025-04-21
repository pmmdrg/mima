import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/post_cubit/post_cubit.dart';
import 'package:mima_flutter/presentation/cubit/refresh_stream_cubit/refresh_stream_cubit.dart';
import 'package:mima_flutter/presentation/cubit/user_cubit/user_cubit.dart';
import 'package:mima_flutter/presentation/layouts/chat_layout.dart';
import 'package:mima_flutter/presentation/layouts/main_layout.dart';
import 'package:mima_flutter/presentation/screens/auth/add_account_screen.dart';
import 'package:mima_flutter/presentation/screens/auth/forgot_password_screen.dart';
import 'package:mima_flutter/presentation/screens/auth/login_screen.dart';
import 'package:mima_flutter/presentation/screens/auth/register_screen.dart';
import 'package:mima_flutter/presentation/screens/chat/contact_screen/contact_screen.dart';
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
        if (!authCubit.state.value.isLoggedIn &&
            state.matchedLocation != RegisterScreen.location &&
            authCubit.state.status != StateStatus.loading) {
          return LoginScreen.location;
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
              builder: (_, __) => MultiBlocProvider(
                providers: [
                  BlocProvider(create: (_) => AccountCubit()),
                  BlocProvider(create: (_) => UserCubit()),
                ],
                child: const AddAccountScreen(),
              ),
            ),
          ],
        ),
        ShellRoute(
          builder: (_, __, child) => MainLayout(child: child),
          routes: <RouteBase>[
            GoRoute(
              path: HomeScreen.path,
              builder: (_, __) => BlocProvider(
                create: (_) => ListPostCubit(),
                child: const HomeScreen(),
              ),
            ),
            GoRoute(
              path: NotificationScreen.path,
              builder: (_, __) => const NotificationScreen(),
            ),
            GoRoute(
              path: ProfileScreen.path,
              builder: (_, state) {
                String accountId = state.extra.toString();

                return BlocProvider(
                  create: (_) => AccountCubit(),
                  child: ProfileScreen(
                    accountId: accountId,
                  ),
                );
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
                path: ContactScreen.path,
                builder: (_, __) => MultiBlocProvider(
                  providers: [
                    BlocProvider(create: (_) => ListAccountCubit()),
                    BlocProvider.value(value: SocketService().listRoomCubit)
                  ],
                  child: const ContactScreen(),
                ),
              ),
            ]),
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
        // GoRoute(
        //   path: DetailChatScreen.pathName,
        //   builder: (context, state) {
        //     final bool isNonNullableMap =
        //         state.extra != null && state.extra is Map<String, String>;
        //     final String userId = isNonNullableMap
        //         ? (state.extra as Map<String, String>)['userId'].toString()
        //         : '';
        //     final String roomId = isNonNullableMap
        //         ? (state.extra as Map<String, String>)['roomId'].toString()
        //         : '';
        //
        //     return MultiBlocProvider(
        //       providers: [
        //         BlocProvider.value(value: SocketService().chatCubit),
        //         BlocProvider(create: (_) => AccountCubit()),
        //         BlocProvider.value(value: SocketService().socketEventCubit),
        //       ],
        //       child: DetailChatScreen(
        //         withUserId: userId,
        //         roomId: roomId,
        //       ),
        //     );
        //   },
        // ),
      ],
    );
  }
}
