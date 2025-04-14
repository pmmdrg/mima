import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/chat_cubit/chat_cubit.dart';
import 'package:mima_flutter/presentation/screens/chat/detail_chat_screen/detail_chat_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_avatar/mima_avatar.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';
import 'package:mima_flutter/presentation/widgets/mima_text_field/mima_text_field.dart';

class InstantMessageScreen extends StatefulWidget {
  static const String pathName = '/instant_message';

  const InstantMessageScreen({super.key});

  @override
  State<InstantMessageScreen> createState() => _InstantMessageScreenState();
}

class _InstantMessageScreenState extends State<InstantMessageScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    context.read<ListAccountCubit>().getAllAccount();
    context.read<ListChattedAccountCubit>().getChattedAccount();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 15.w),
          child: BlocBuilder<ListAccountCubit, BaseState<List<Account>>>(
              builder: (context, state) {
            return Column(
              children: [
                MimaTextField(
                  prefixIcon: Container(
                    padding: EdgeInsets.only(
                      top: 5.h,
                      bottom: 5.h,
                      left: 15.w,
                      right: 5.w,
                    ),
                    child: MimaIcon(
                      size: 24.0,
                      svgIcon: AppIcons.getIcon(AppIcons.searchIcon),
                    ),
                  ),
                  hintText: AppStrings.search,
                ),
                Container(
                  margin: EdgeInsets.symmetric(vertical: 12.h),
                  height: 75.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () => context.push(
                          DetailChatScreen.pathName,
                          extra: state.value[index].userId,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Column(
                            spacing: 2.h,
                            children: [
                              MimaAvatar(
                                size: 50.h,
                                avatarUrl: state.value[index].avatarUrl,
                              ),
                              MimaText(
                                text: state.value[index].displayName,
                                style: context.appTextTheme.bodySmall,
                              )
                            ],
                          ),
                        ),
                      );
                    },
                    itemCount: state.value.length,
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
