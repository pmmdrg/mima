import 'dart:async';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/core/utils/app_utils.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';
import 'package:mima_flutter/domain/entities/message/message.dart';
import 'package:mima_flutter/domain/entities/room/room.dart';
import 'package:mima_flutter/presentation/cubit/app_cubits.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/message_cubit/message_cubit.dart';
import 'package:mima_flutter/presentation/cubit/room_cubit/room_cubit.dart';
import 'package:mima_flutter/presentation/widgets/mima_avatar/mima_avatar.dart';
import 'package:mima_flutter/presentation/widgets/mima_bottom_sheet/mima_image_bottom_sheet.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/presentation/widgets/mima_loading/mima_loading.dart';
import 'package:mima_flutter/presentation/widgets/mima_message/mima_message.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';
import 'package:mima_flutter/presentation/widgets/mima_text_field/mima_text_field.dart';

class DetailChatScreen extends StatefulWidget {
  static const String path = '/detail_chat';
  static const String location = '/detail_chat';

  const DetailChatScreen({super.key, required this.roomId});

  final String roomId;

  @override
  State<DetailChatScreen> createState() => _DetailChatScreenState();
}

class _DetailChatScreenState extends State<DetailChatScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final double _appbarHeight = 100.h;
  final List<Message> _reversedListMessage = [];

  int _page = 1;

  late ScrollController _scrollController;
  late ScrollController _bottomScrollController;
  late DraggableScrollableController _dragController;
  late TextEditingController _messageController;

  Timer? _typingTimer;
  Account? _selfAccount;
  Account? _opponentAccount;

  void _detailChatListener(BuildContext context, BaseState<Room?> roomState) {
    if (roomState.value != null) {
      _selfAccount = roomState.value!.members?.firstWhereOrNull((member) =>
              member.accountId == SocketService().currentAccountId) ??
          const Account();
      _opponentAccount = roomState.value!.members?.firstWhereOrNull((member) =>
              member.accountId != SocketService().currentAccountId) ??
          const Account();
    }
  }

  Widget _buildOpponentName() {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MimaText(
              text: _opponentAccount?.displayName ?? AppStrings.unknownUser),
          MimaText(
            text:
                '@${_opponentAccount?.username ?? AppStrings.unknownUsername}',
            style:
                context.appTextTheme.labelSmall?.copyWith(color: AppColor.grey),
          ),
        ],
      ),
    );
  }

  void _onTextChanged(String value) {
    if (_typingTimer?.isActive ?? false) _typingTimer?.cancel();

    _typingTimer = Timer(const Duration(milliseconds: 200), () {
      if (value.isNotEmpty) {
        SocketService().textingMessage(
          widget.roomId,
        );
      }
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.minScrollExtent + 50) {
      context
          .read<ChatCubit>()
          .getChatHistory(page: _page, roomId: widget.roomId);
    }
  }

  @override
  void initState() {
    super.initState();

    _messageController = TextEditingController();
    _scrollController = ScrollController();
    _bottomScrollController = ScrollController();
    _dragController = DraggableScrollableController();

    AppCubits.messageCubit.messageController.stream.listen((message) {
      _reversedListMessage.add(message);
      _listKey.currentState
          ?.insertItem(0, duration: AppConstants.messageDuration);
    });

    _scrollController.addListener(_onScroll);

    context.read<RoomCubit>().getRoomByRoomId(widget.roomId);
    context.read<ChatCubit>().getChatHistory(roomId: widget.roomId);
  }

  @override
  void dispose() {
    _bottomScrollController.dispose();
    _dragController.dispose();
    _messageController.dispose();
    _scrollController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RoomCubit, BaseState<Room?>>(
        listener: _detailChatListener,
        builder: (context, roomState) {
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
                child: Row(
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
                      avatarUrl: _opponentAccount?.avatarUrl,
                    ),
                    _buildOpponentName(),
                    MimaIconButton(
                      onPressed: () {
                        context.pop();
                      },
                      icon: MimaIcon(
                        svgIcon: AppIcons.getIcon(AppIcons.optionIcon),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            body: StreamBuilder<List<Message>>(
                stream: AppCubits.chatCubit.state,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(
                      child: MimaLoading(),
                    );
                  }

                  _reversedListMessage.addAll(snapshot.data!);

                  return Column(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                              left: 8.w, right: 8.w, bottom: 6.h),
                          child: AnimatedList(
                            key: _listKey,
                            controller: _scrollController,
                            reverse: true,
                            itemBuilder: (context, index, animation) {
                              return SizeTransition(
                                sizeFactor: animation,
                                axisAlignment: -1,
                                child: MimaMessage(
                                  data: _reversedListMessage.reversed.toList(),
                                  index: index,
                                ),
                              );
                            },
                            initialItemCount: _reversedListMessage.length,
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
                              onPressed: () =>
                                  AppUtils.showChooseImageBottomSheet(
                                context,
                                title: AppStrings.chooseImage,
                                dragController: _dragController,
                                child: const MimaImageBottomSheet(),
                              ),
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
                                  horizontal: 12.w,
                                  vertical: 7.h,
                                ),
                                onChanged: _onTextChanged,
                              ),
                            ),
                            MimaIconButton(
                              onPressed: () {
                                final List<File> files =
                                    AppCubits.convertToFileCubit.state.value;

                                if (_messageController.text.isNotEmpty ||
                                    files.isNotEmpty) {
                                  context.read<MessageCubit>().sendMessage(
                                      roomId: widget.roomId,
                                      sender: _selfAccount ?? const Account(),
                                      text: _messageController.text,
                                      files: files,
                                      mentionIds: [],
                                      accountSeenIds:
                                          _selfAccount?.accountId != null
                                              ? [_selfAccount!.accountId!]
                                              : []);

                                  _messageController.clear();
                                }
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
                }),
          );
        });
  }
}
