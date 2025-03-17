import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/presentation/screens/home/home_screen/home_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  static const String pathName = '/notifications';

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, __) {
        context.go(HomeScreen.pathName);
      },
      child: const Center(
        child: MimaText(
          text: 'Notification',
        ),
      ),
    );
  }
}
