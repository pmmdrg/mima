import 'package:flutter/material.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class InstantMessageScreen extends StatefulWidget {
  static const String pathName = '/instant_message';

  const InstantMessageScreen({super.key});

  @override
  State<InstantMessageScreen> createState() => _InstantMessageScreenState();
}

class _InstantMessageScreenState extends State<InstantMessageScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: MimaText(
          text: 'Instant Message',
        ),
      ),
    );
  }
}
