import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mima_flutter/core/utils/app_utils.dart';
import 'package:mima_flutter/domain/entities/post/post.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/post_cubit/post_cubit.dart';
import 'package:mima_flutter/presentation/widgets/mima_post/mima_post.dart';

class HomeScreen extends StatefulWidget {
  static const String path = '/';
  static const String location = '/';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  int page = 1;
  int currentPostIndex = 0;
  List<Post> listPost = [];

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    context.read<ListPostCubit>().getAllPost(page: page);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return PopScope(
      onPopInvokedWithResult: (_, __) => SystemNavigator.pop(),
      child: BlocConsumer<ListPostCubit, BaseState<List<Post>>>(
        listener: (context, state) {
          if (state.status == StateStatus.error &&
              state.message?.isNotEmpty == true) {
            AppUtils.showOverlayEntry(context, state.message!);
          }

          listPost = state.value;
        },
        builder: (_, state) {
          return Center(
            child: state.value.isNotEmpty == true
                ? MimaPost(
                    listPost: state.value,
                    currPostIndex: currentPostIndex,
                    onNextPost: () {
                      if (currentPostIndex >= state.value.length - 3) {
                        page = page + 1;

                        context.read<ListPostCubit>().getAllPost(page: page);
                      }

                      setState(() {
                        currentPostIndex++;
                      });
                    },
                    onPrevPost: () => setState(() {
                      currentPostIndex--;
                    }),
                  )
                : const SizedBox(),
          );
        },
      ),
    );
  }
}
