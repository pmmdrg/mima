import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/domain/entities/message.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/chat_cubit/chat_cubit.dart';
import 'package:mima_flutter/presentation/widgets/mima_avatar/mima_avatar.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';
import 'package:mima_flutter/presentation/widgets/mima_text_field/mima_text_field.dart';

class DetailChatScreen extends StatefulWidget {
  static const String pathName = '/detail_chat';

  const DetailChatScreen({super.key, required this.withUserId});

  final String withUserId;

  @override
  State<DetailChatScreen> createState() => _DetailChatScreenState();
}

class _DetailChatScreenState extends State<DetailChatScreen> {
  final double _appbarHeight = 100.h;
  late TextEditingController _messageController;

  @override
  void initState() {
    super.initState();

    _messageController = TextEditingController();

    context.read<ChatCubit>().getChatHistory(withUserId: widget.withUserId);
    context.read<AccountCubit>().getAccountByUserId(widget.withUserId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(_appbarHeight),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
          height: _appbarHeight,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: context.secondary),
            ),
          ),
          child: BlocBuilder<AccountCubit, BaseState<Account?>>(
              builder: (context, state) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 10.w,
              children: [
                MimaIconButton(
                  onPressed: () => context.pop(),
                  icon: MimaIcon(
                    svgIcon: AppIcons.getIcon(AppIcons.backIcon),
                  ),
                ),
                MimaAvatar(
                  avatarUrl: state.value?.avatarUrl,
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MimaText(
                          text: state.value?.displayName ??
                              AppStrings.unknownUser),
                      MimaText(
                        text:
                            '@${state.value?.username ?? AppStrings.unknownUsername}',
                        style: context.appTextTheme.labelSmall
                            ?.copyWith(color: AppColor.grey),
                      ),
                    ],
                  ),
                ),
                MimaIconButton(
                  onPressed: () => context.pop(),
                  icon: MimaIcon(
                    svgIcon: AppIcons.getIcon(AppIcons.optionIcon),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
      body: BlocBuilder<ChatCubit, BaseState<List<Message>>>(
        builder: (context, state) {
          final List<Message> reversedListMessage =
              state.value.reversed.toList();

          return Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    reverse: true,
                    itemBuilder: (context, index) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment:
                            reversedListMessage[index].from == widget.withUserId
                                ? CrossAxisAlignment.end
                                : CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 2.h),
                            padding: EdgeInsets.symmetric(
                                vertical: 5.w, horizontal: 5.h),
                            decoration: BoxDecoration(
                                border: Border.all(
                                  color: context.secondary,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(5.r)),
                            child:
                                MimaText(text: reversedListMessage[index].text),
                          ),
                        ],
                      );
                    },
                    itemCount: state.value.length,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.only(
                  bottom: 20.h,
                  left: 12.w,
                  right: 12.w,
                  top: 5.h,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      width: 1.0,
                      color: context.secondary,
                    ),
                  ),
                ),
                child: Row(
                  spacing: 10.w,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    MimaIconButton(
                      onPressed: null,
                      icon: MimaIcon(
                        svgIcon: AppIcons.getIcon(AppIcons.addIcon),
                      ),
                    ),
                    MimaIconButton(
                      onPressed: null,
                      icon: MimaIcon(
                        svgIcon: AppIcons.getIcon(AppIcons.photoIcon),
                      ),
                    ),
                    Expanded(
                      child: MimaTextField(
                        controller: _messageController,
                        isDense: true,
                        style: context.appTextTheme.bodySmall,
                        hintText: 'Aa',
                        minLines: 1,
                        maxLines: 5,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 12.w, vertical: 7.h),
                      ),
                    ),
                    MimaIconButton(
                      onPressed: () {
                        context.read<ChatCubit>().sendMessage(
                            to: widget.withUserId,
                            text: _messageController.text);

                        _messageController.clear();
                      },
                      icon: MimaIcon(
                        svgIcon: AppIcons.getIcon(AppIcons.sendIcon),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
