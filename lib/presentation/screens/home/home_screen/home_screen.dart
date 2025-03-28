import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/domain/entities/post.dart';
import 'package:mima_flutter/presentation/cubit/post_cubit/post_cubit.dart';
import 'package:mima_flutter/presentation/widgets/mima_post/mima_post.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String pathName = '/';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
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
      child: BlocProvider(
        create: (_) => ListPostCubit(),
        child: BlocBuilder<ListPostCubit, List<Post>?>(
          builder: (_, state) {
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

  @override
  bool get wantKeepAlive => true;
}
