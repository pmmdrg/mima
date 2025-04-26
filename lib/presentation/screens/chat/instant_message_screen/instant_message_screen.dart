import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/extensions/date_time_extension.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';
import 'package:mima_flutter/domain/entities/room/room.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/room_cubit/room_cubit.dart';
import 'package:mima_flutter/presentation/screens/chat/detail_chat_screen/detail_chat_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_avatar/mima_avatar.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';
import 'package:mima_flutter/presentation/widgets/mima_text_field/mima_text_field.dart';

class InstantMessageScreen extends StatefulWidget {
  static const String path = '/instant_message';
  static const String location = '/instant_message';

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
    context
        .read<ListRoomCubit>()
        .getRoomByAccountId(accountId: SocketService().currentAccountId);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 15.w),
          child: Column(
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
                child: BlocListener<RoomCubit, BaseState<Room?>>(
                  listener: (context, state) {
                    if (state.status == StateStatus.success &&
                        state.value?.roomId != null) {
                      context.push(DetailChatScreen.location,
                          extra: state.value!.roomId);
                    }
                  },
                  child:
                      BlocBuilder<ListAccountCubit, BaseState<List<Account>>>(
                    builder: (context, state) {
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              if (state.value[index].accountId != null) {
                                context.read<RoomCubit>().getOrCreateRoom(
                                    SocketService().currentAccountId,
                                    state.value[index].accountId!);
                              }
                            },
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 5.w),
                              child: Column(
                                spacing: 2.h,
                                children: [
                                  MimaAvatar(
                                    size: 50,
                                    avatarUrl: state.value[index].avatarUrl,
                                  ),
                                  SizedBox(
                                    width: 60.w,
                                    child: MimaText(
                                      text: state.value[index].displayName ??
                                          AppStrings.unknownUser,
                                      style: context.appTextTheme.bodySmall,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        itemCount: state.value.length,
                      );
                    },
                  ),
                ),
              ),
              BlocBuilder<ListRoomCubit, BaseState<List<Room>>>(
                builder: (context, state) {
                  return Column(
                    spacing: 15.h,
                    children: state.value
                        .map((room) => GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () {
                                context.push(DetailChatScreen.location,
                                    extra: room.roomId);
                              },
                              child: Row(
                                spacing: 10.w,
                                children: [
                                  MimaAvatar(
                                    avatarUrl: room.getConversationAvatarUrl(
                                        SocketService().currentAccountId),
                                  ),
                                  Expanded(
                                    child: Column(
                                      spacing: 4.h,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        MimaText(
                                          text: room.getConversationName(
                                                  SocketService()
                                                      .currentAccountId) ??
                                              AppStrings.unknownConversation,
                                          style: context.appTextTheme.bodyMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w600),
                                        ),
                                        room.lastMessage == null ||
                                                room.lastMessage?.text == null
                                            ? const SizedBox()
                                            : MimaText(
                                                text: room.lastMessage!.sender
                                                            ?.accountId ==
                                                        SocketService()
                                                            .currentAccountId
                                                    ? room.lastMessage!.text!
                                                    : '${AppStrings.you}: ${room.lastMessage!.text}',
                                                style: room.lastMessage!
                                                            .accountSeens
                                                            ?.contains(context
                                                                .read<
                                                                    AccountCubit>()
                                                                .state
                                                                .value) ==
                                                        true
                                                    ? context
                                                        .appTextTheme.bodySmall
                                                    : context
                                                        .appTextTheme.bodySmall
                                                        ?.copyWith(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                      ],
                                    ),
                                  ),
                                  room.lastMessage?.accountSeens?.contains(
                                              context
                                                  .read<AccountCubit>()
                                                  .state
                                                  .value) ==
                                          true
                                      ? const SizedBox()
                                      : MimaIcon(
                                          size: 20.0,
                                          svgIcon: AppIcons.getIcon(
                                              AppIcons.fireIcon),
                                        ),
                                  room.lastMessage == null
                                      ? const SizedBox()
                                      : MimaText(
                                          text: room.lastMessage!.createdAt
                                              .formatMessageTime(),
                                          style: context.appTextTheme.bodySmall,
                                        ),
                                ],
                              ),
                            ))
                        .toList(),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
