import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/screens/home_screen/home_screen.dart';
import 'package:mima_flutter/widgets/mima_text/mima_text.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static const String pathName = '/profile';

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, __) {
        context.go(HomeScreen.pathName);
      },
      child: const Center(
        child: MimaText(
          text: 'Profile',
        ),
      ),
    );
  }
}
