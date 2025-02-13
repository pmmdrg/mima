import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/bloc_cubit/post_bloc_cubit/post_cubit.dart';
import 'package:mima_flutter/models/post_model.dart';
import 'package:mima_flutter/widgets/mima_post/mima_post.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String pathName = '/';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, __) {
        SystemNavigator.pop();
      },
      child: BlocProvider(
        create: (_) => MultiPostCubit(),
        child: BlocBuilder<MultiPostCubit, List<PostModel>>(
          builder: (context, state) {
            context.read<MultiPostCubit>().getAllPost();

            return Center(
              child: MimaPost(
                listPost: state,
                currPostIndex: 0,
              ),
            );
          },
        ),
      ),
    );
  }
}
