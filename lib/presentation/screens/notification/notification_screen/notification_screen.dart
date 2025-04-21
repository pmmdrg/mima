import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/presentation/screens/home/home_screen/home_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class NotificationScreen extends StatefulWidget {
  static const String path = '/notifications';
  static const String location = '/view_full_image';

  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return PopScope(
      onPopInvokedWithResult: (_, __) {
        context.go(HomeScreen.location);
      },
      child: const Center(
        child: MimaText(
          text: 'Notification',
        ),
      ),
    );
  }
}
