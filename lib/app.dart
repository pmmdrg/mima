import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/core/configs/providers.dart';
import 'package:mima_flutter/core/configs/themes.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/app_cubits.dart';
import 'package:mima_flutter/routes/routes.dart';
import 'package:provider/provider.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final Routes _routes;
  late AccountCubit _accountCubit;

  void _onTapPushNotification(RemoteMessage remoteMessage) {
    if (remoteMessage.data['url'].toString().isNotEmpty) {
      if (remoteMessage.data['extraUrlInfo'].toString().isNotEmpty) {
        _routes.router.go(remoteMessage.data['url'].toString(),
            extra: remoteMessage.data['extraUrlInfo'].toString());
      } else {
        _routes.router.go(remoteMessage.data['url'].toString());
      }
    }
  }

  @override
  void initState() {
    super.initState();

    AppCubits.init();

    _routes = Routes(AppCubits.authCubit);
    _accountCubit = AccountCubit();

    FirebaseMessaging.instance.getInitialMessage().then((remoteMessage) {
      if (remoteMessage != null) {
        _onTapPushNotification(remoteMessage);
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen(_onTapPushNotification);

    FirebaseMessaging.instance.onTokenRefresh.listen((token) {
      _accountCubit.updateAccountDeviceToken(
        token,
        SocketService().currentAccountId,
      );
    });
  }

  @override
  void dispose() {
    AppCubits.dispose();
    _accountCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);

    return BlocProvider.value(
      value: AppCubits.authCubit,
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
