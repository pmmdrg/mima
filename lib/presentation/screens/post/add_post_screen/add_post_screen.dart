import 'package:flutter/material.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class AddPostScreen extends StatefulWidget {
  static const String path = '/add_post';
  static const String location = '/add_post';

  const AddPostScreen({super.key});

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
