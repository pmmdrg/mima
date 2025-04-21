import 'package:flutter/material.dart';
import 'package:mima_flutter/presentation/screens/auth/login_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  static const String path = 'forgot_password';
  static const String location = '${LoginScreen.path}/$path';

  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
