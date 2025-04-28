import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/core/configs/providers.dart';
import 'package:mima_flutter/core/configs/themes.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:mima_flutter/presentation/cubit/message_cubit/message_cubit.dart';
import 'package:mima_flutter/presentation/cubit/room_cubit/room_cubit.dart';
import 'package:mima_flutter/routes/routes.dart';
import 'package:provider/provider.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AuthCubit _authCubit;
  late final Routes _routes;
  final ChatCubit _chatCubit = ChatCubit();
  final ListRoomCubit _listRoomCubit = ListRoomCubit();
  final SocketEventCubit _socketEventCubit = SocketEventCubit();
  final SocketService _socketService = SocketService();
  final MessageCubit _messageCubit = MessageCubit();

  @override
  void initState() {
    super.initState();

    _authCubit = AuthCubit();
    _routes = Routes(_authCubit);
    _socketService.setupCubit(
      _chatCubit,
      _listRoomCubit,
      _socketEventCubit,
      _messageCubit,
    );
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
