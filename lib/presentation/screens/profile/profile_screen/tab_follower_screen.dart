import 'package:flutter/material.dart';
import 'package:mima_flutter/presentation/widgets/mima_card/mima_card.dart';

class TabFollowerScreen extends StatelessWidget {
  static const String path = '/tab_follower';
  static const String location = '/tab_follower';

  const TabFollowerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) => const MimaCard(),
      itemCount: 50,
    );
  }
}
