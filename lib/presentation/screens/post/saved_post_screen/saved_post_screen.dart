import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/presentation/screens/home/home_screen/home_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class SavedPostScreen extends StatefulWidget {
  static const String path = '/saved_posts';
  static const String location = '/saved_posts';

  const SavedPostScreen({super.key});

  @override
  State<SavedPostScreen> createState() => _SavedPostScreenState();
}

class _SavedPostScreenState extends State<SavedPostScreen>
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
          text: 'Saved Post',
        ),
      ),
    );
  }
}
