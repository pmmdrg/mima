import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/core/configs/providers.dart';
import 'package:mima_flutter/core/configs/themes.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/app_cubits.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:mima_flutter/routes/routes.dart';
import 'package:provider/provider.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  RemoteMessage? _initialMessage;

  late final AuthCubit _authCubit;
  late final Routes _routes;

  final AccountCubit _accountCubit = AccountCubit();

  Future<void> _getToken() async {
    String? token = await FirebaseMessaging.instance.getToken();

    if (token != null) {
      _accountCubit.updateAccountDeviceToken(
        token,
        SocketService().currentAccountId,
      );
    }
  }

  Future<void> _getApnsToken() async {
    String? token = await FirebaseMessaging.instance.getAPNSToken();

    if (token != null) {
      _accountCubit.updateAccountDeviceToken(
        token,
        SocketService().currentAccountId,
      );
    }
  }

  @override
  void initState() {
    super.initState();

    _authCubit = AuthCubit();
    _routes = Routes(_authCubit);

    FirebaseMessaging.instance.getInitialMessage().then((remoteMessage) {
      if (remoteMessage != null) {
        setState(() {
          _initialMessage = remoteMessage;
        });
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((remoteMessage) {});

    _authCubit.stream.listen((authState) {
      if (authState.value.isLoggedIn ?? false) {
        _getToken();
        _getApnsToken();
      }
    });

    FirebaseMessaging.instance.onTokenRefresh.listen((token) {
      _accountCubit.updateAccountDeviceToken(
        token,
        SocketService().currentAccountId,
      );
    });

    AppCubits.init();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);

    return BlocProvider.value(
      value: _authCubit,
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: MaterialApp.router(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeProvider.themeMode,
          debugShowCheckedModeBanner: false,
          routerConfig: _routes.router,
        ),
      ),
    );
  }
}
