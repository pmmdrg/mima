import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/extensions/cubit_extension.dart';
import 'package:mima_flutter/core/extensions/date_time_extension.dart';
import 'package:mima_flutter/core/mixins/app_mixin.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';
import 'package:mima_flutter/domain/entities/room/room.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/app_cubits.dart';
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
    with AutomaticKeepAliveClientMixin, AppMixin {
  late RoomCubit _roomCubit;
  late ListAccountCubit _listAccountCubit;

  void _onlineAccountListener(BuildContext context, BaseState<Room?> state) {
    if (state.status == StateStatus.success && state.value?.roomId != null) {
      context.push(DetailChatScreen.location, extra: state.value!.roomId);
    }
  }

  void _onTapOnlineAccount(BaseState<List<Account>> state, int index) {
    if (state.value[index].accountId != null) {
      _roomCubit.getOrCreateRoom(
          currentAccountId, state.value[index].accountId!);
    }
  }

  void _onTapChattedAccount(Room room) {
    context.push(DetailChatScreen.location, extra: room.roomId);
  }

  bool _checkSelfSent(Room room) {
    return room.lastMessage?.sender?.accountId == currentAccountId;
  }

  bool _checkSeen(Room room) {
    if (room.lastMessage?.accountSeens == null) {
      return false;
    }

    for (final account in room.lastMessage!.accountSeens!) {
      if (account.accountId == currentAccountId) {
        return true;
      }
    }
    return false;
  }

  Widget _buildConversationName(Room room) {
    return MimaText(
      text: room.getConversationName(currentAccountId) ??
          AppStrings.unknownConversation,
      style: context.appTextTheme.bodySmall?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildLastMessage(Room room) {
    bool isNotEmptyText = room.lastMessage?.text?.isNotEmpty == true;
    bool isNotEmptyFile = room.lastMessage?.files?.isNotEmpty == true;

    if (isNotEmptyText) {
      return MimaText(
        text: !_checkSelfSent(room)
            ? room.lastMessage!.text!
            : '${AppStrings.you}: ${room.lastMessage!.text}',
        style: _checkSeen(room)
            ? context.appTextTheme.bodySmall
            : context.appTextTheme.bodySmall
                ?.copyWith(fontWeight: FontWeight.w600),
        overflow: TextOverflow.ellipsis,
      );
    } else if (isNotEmptyFile) {
      return MimaText(
        text: !_checkSelfSent(room)
            ? '${room.getConversationName(currentAccountId) ?? AppStrings.unknownConversation} ${AppStrings.sentFile}'
            : '${AppStrings.you} ${AppStrings.sentFile}',
        style: _checkSeen(room)
            ? context.appTextTheme.bodySmall
            : context.appTextTheme.bodySmall
                ?.copyWith(fontWeight: FontWeight.w600),
        overflow: TextOverflow.ellipsis,
      );
    }

    return const SizedBox();
  }

  Widget _buildSeenIcon(Room room) {
    return _checkSeen(room)
        ? const SizedBox()
        : MimaIcon(
            size: 20.0,
            svgIcon: AppIcons.getIcon(AppIcons.fireIcon),
          );
  }

  Widget _buildSentTime(Room room) {
    return room.lastMessage == null
        ? const SizedBox()
        : MimaText(
            text: room.lastMessage!.createdAt.formatMessageTime(),
            style: context.appTextTheme.bodySmall,
          );
  }

  List<Widget> _buildListChatted(List<Room> chattedAccount) {
    return chattedAccount
        .map((room) => GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _onTapChattedAccount(room),
              child: Row(
                spacing: 10.w,
                children: [
                  MimaAvatar(
                    avatarUrl: room.getConversationAvatarUrl(currentAccountId),
                  ),
                  Expanded(
                    child: Column(
                      spacing: 4.h,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildConversationName(room),
                        _buildLastMessage(room),
                      ],
                    ),
                  ),
                  _buildSeenIcon(room),
                  _buildSentTime(room),
                ],
              ),
            ))
        .toList();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    _roomCubit = RoomCubit();
    _listAccountCubit = ListAccountCubit();

    _listAccountCubit.getAllAccount();

    AppCubits.listRoomCubit.getRoomByAccountId(accountId: currentAccountId);
  }

  @override
  void dispose() {
    _roomCubit.close();
    _listAccountCubit.close();

    super.dispose();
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
                child: _roomCubit.blocListener(
                  listener: _onlineAccountListener,
                  child: _listAccountCubit.blocBuilder(
                    builder: (context, state) {
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () => _onTapOnlineAccount(state, index),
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
              AppCubits.listRoomCubit.blocBuilder(
                builder: (context, state) {
                  return Column(
                    spacing: 15.h,
                    children: _buildListChatted(state.value),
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
