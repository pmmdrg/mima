import 'package:flutter/material.dart';
import 'package:mima_flutter/presentation/widgets/mima_card/mima_card.dart';

class TabFollowerScreen extends StatelessWidget {
  const TabFollowerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) => MimaCard(),
      itemCount: 50,
    );
  }
}
