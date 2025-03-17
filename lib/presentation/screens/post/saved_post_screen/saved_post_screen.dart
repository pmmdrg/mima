import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/presentation/screens/home/home_screen/home_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class SavedPostScreen extends StatefulWidget {
  const SavedPostScreen({super.key});

  static const String pathName = '/saved_posts';

  @override
  State<SavedPostScreen> createState() => _SavedPostScreenState();
}

class _SavedPostScreenState extends State<SavedPostScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, __) {
        context.go(HomeScreen.pathName);
      },
      child: const Center(
        child: MimaText(
          text: 'Saved Post',
        ),
      ),
    );
  }
}
