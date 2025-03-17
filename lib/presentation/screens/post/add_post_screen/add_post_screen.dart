import 'package:flutter/material.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  static const String pathName = '/add_post';

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: MimaText(
          text: 'Add Post',
        ),
      ),
    );
  }
}
