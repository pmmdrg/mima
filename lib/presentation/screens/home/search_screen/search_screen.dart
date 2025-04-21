import 'package:flutter/material.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class SearchScreen extends StatefulWidget {
  static const String path = '/search';
  static const String location = '/search';

  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: MimaText(
          text: 'Search',
        ),
      ),
    );
  }
}
