import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:mima_flutter/routes/routes.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final Routes _routes = Routes();

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('vi')],
      path: 'langs',
      fallbackLocale: const Locale('en'),
      child: MaterialApp.router(
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        theme: ThemeData(fontFamily: 'Inter', useMaterial3: true),
        debugShowCheckedModeBanner: false,
        routerConfig: _routes.router,
      ),
    );
  }
}
