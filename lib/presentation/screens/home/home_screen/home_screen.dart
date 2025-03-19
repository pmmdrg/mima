import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/data/models/post_model.dart';
import 'package:mima_flutter/presentation/cubit/post_cubit/post_cubit.dart';
import 'package:mima_flutter/presentation/widgets/mima_post/mima_post.dart';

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
      onPopInvokedWithResult: (_, __) => SystemNavigator.pop(),
      child: BlocProvider(
        create: (_) => ListPostCubit(),
        child: BlocBuilder<ListPostCubit, List<PostModel>?>(
          builder: (context, state) {
            context.read<ListPostCubit>().getAllPost();

            return Center(
              child: state?.isNotEmpty == true
                  ? MimaPost(listPost: state!, currPostIndex: 0)
                  : const SizedBox(),
            );
          },
        ),
      ),
    );
  }
}
