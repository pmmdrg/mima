import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/domain/entities/post.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/post_cubit/post_cubit.dart';
import 'package:mima_flutter/presentation/widgets/mima_post/mima_post.dart';

class HomeScreen extends StatefulWidget {
  static const String pathName = '/';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    context.read<ListPostCubit>().getAllPost();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return PopScope(
      onPopInvokedWithResult: (_, __) => SystemNavigator.pop(),
      child: BlocBuilder<ListPostCubit, BaseState<List<Post>>>(
        builder: (_, state) {
          return Center(
            child: state.initialState.isNotEmpty == true
                ? MimaPost(listPost: state.initialState, currPostIndex: 0)
                : const SizedBox(),
          );
        },
      ),
    );
  }
}
