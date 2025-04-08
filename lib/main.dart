import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/app.dart';
import 'package:mima_flutter/firebase_options.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(EasyLocalization(
    supportedLocales: const [Locale('en'), Locale('vi')],
    path: 'langs',
    fallbackLocale: const Locale('en'),
    child: BlocProvider(
      create: (_) => AuthCubit(),
      child: const MyApp(),
    ),
  ));
}
