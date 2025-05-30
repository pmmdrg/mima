import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mima_flutter/core/extensions/cubit_extension.dart';
import 'package:mima_flutter/core/utils/app_utils.dart';
import 'package:mima_flutter/domain/entities/post/post.dart';
import 'package:mima_flutter/presentation/cubit/app_cubits.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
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
  List<Post> listPost = [];

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    AppCubits.listPostCubit.getAllPost();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return PopScope(
      onPopInvokedWithResult: (_, __) => SystemNavigator.pop(),
      child: AppCubits.listPostCubit.blocBuilder(
        builder: (_, state) {
          if (state.status == StateStatus.error &&
              state.message?.isNotEmpty == true) {
            AppUtils.showOverlayEntry(context, state.message!);
          }

          listPost = state.value;

          return Center(
            child: state.value.isNotEmpty == true
                ? MimaPost(
                    listPost: state.value,
                    onNextPost: () {
                      AppCubits.currentPostIndex
                          .add(AppCubits.currentPostIndex.value + 1);

                      if (AppCubits.currentPostIndex.value <=
                          state.value.length - 3) {
                        return;
                      }

                      AppCubits.listPostCubit.loadMore();
                    },
                    onPrevPost: () => AppCubits.currentPostIndex
                        .add(AppCubits.currentPostIndex.value - 1),
                  )
                : const SizedBox(),
          );
        },
      ),
    );
  }
}
