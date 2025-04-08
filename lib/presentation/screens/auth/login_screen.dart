import 'package:flutter/material.dart';
import 'package:mima_flutter/core/constants/images.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class LoginScreen extends StatefulWidget {
  static const String pathName = '/login';

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppImages.logo,
              width: 100,
              height: 100,
            ),
            MimaText(
              text: AppStrings.welcome,
              style: TextStyle(
                fontSize: 30.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
