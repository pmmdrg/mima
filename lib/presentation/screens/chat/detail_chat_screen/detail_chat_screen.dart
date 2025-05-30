import 'dart:async';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/configs/socket_events.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/extensions/cubit_extension.dart';
import 'package:mima_flutter/core/mixins/app_mixin.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/core/utils/app_utils.dart';
import 'package:mima_flutter/domain/entities/account/account.dart';
import 'package:mima_flutter/domain/entities/message/message.dart';
import 'package:mima_flutter/domain/entities/room/room.dart';
import 'package:mima_flutter/presentation/cubit/app_cubits.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/room_cubit/room_cubit.dart';
import 'package:mima_flutter/presentation/screens/chat/instant_message_screen/instant_message_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_avatar/mima_avatar.dart';
import 'package:mima_flutter/presentation/widgets/mima_bottom_sheet/mima_image_bottom_sheet.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/presentation/widgets/mima_loading/mima_loading.dart';
import 'package:mima_flutter/presentation/widgets/mima_message/mima_message.dart';
import 'package:mima_flutter/presentation/widgets/mima_shimmer/mima_shimmer.dart';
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

class _DetailChatScreenState extends State<DetailChatScreen>
    with TickerProviderStateMixin, AppMixin {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final double _appbarHeight = 100.h;
  final List<Message> _reversedListMessage = [];

  late ScrollController _scrollController;
  late ScrollController _bottomScrollController;
  late DraggableScrollableController _dragController;
  late TextEditingController _messageController;
  late AnimationController _partnerTextingAnimationController;
  late RoomCubit _roomCubit;

  Timer? _typingTimer;
  Timer? _stopTypingTimer;
  Account? _selfAccount;
  Account? _opponentAccount;

  void _detailChatListener(BuildContext context, BaseState<Room?> roomState) {
    if (roomState.value != null) {
      _selfAccount = roomState.value!.members?.firstWhereOrNull(
              (member) => member.accountId == currentAccountId) ??
          const Account();
      _opponentAccount = roomState.value!.members?.firstWhereOrNull(
              (member) => member.accountId != currentAccountId) ??
          const Account();

      if (_selfAccount!.displayName != null) {
        SocketService().seenMessage(widget.roomId, _selfAccount!.displayName!);
      }
    }
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200.0) {
      if (AppCubits.chatCubit.state.isLoading ||
          AppCubits.chatCubit.state.hasMore == false) {
        return;
      }

      AppCubits.chatCubit.loadMoreChatHistory(roomId: widget.roomId);
    }
  }

  void _onTapImageButton() {
    AppUtils.showChooseImageBottomSheet(
      context,
      title: AppStrings.chooseImage,
      dragController: _dragController,
      child: const MimaImageBottomSheet(),
    );
  }

  void _onTextChanged(String value) {
    _typingTimer?.cancel();

    _typingTimer = Timer(const Duration(milliseconds: 200), () {
      if (value.isNotEmpty) {
        SocketService()
            .textingMessage(widget.roomId, _selfAccount?.displayName);
      }
    });

    _stopTypingTimer?.cancel();

    _stopTypingTimer = Timer(const Duration(seconds: 2), () {
      SocketService().textingMessage(widget.roomId, '');
    });
  }

  void _onSendPressed() async {
    final List<File> files = AppCubits.convertToFileCubit.state.value;

    if (_messageController.text.isNotEmpty || files.isNotEmpty) {
      await AppCubits.messageCubit.sendMessage(
        roomId: widget.roomId,
        sender: _selfAccount ?? const Account(),
        text: _messageController.text,
        files: files,
        mentionIds: [],
        accountSeenIds:
            _selfAccount?.accountId != null ? [_selfAccount!.accountId!] : [],
      );

      _messageController.clear();
      AppCubits.convertToFileCubit.clear();
    }
  }

  Widget _buildOpponentName() {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 2.0,
        children: [
          _opponentAccount?.displayName == null
              ? MimaShimmer(
                  child: Container(
                    height: 14.sp,
                    width: 150.w,
                    decoration: BoxDecoration(
                      color: context.primary,
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                  ),
                )
              : MimaText(text: _opponentAccount!.displayName!),
          _opponentAccount?.username == null
              ? MimaShimmer(
                  child: Container(
                    height: 14.sp,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: context.primary,
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                  ),
                )
              : MimaText(
                  text: '@${_opponentAccount!.username!}',
                  style: context.appTextTheme.labelSmall
                      ?.copyWith(color: AppColor.grey),
                ),
        ],
      ),
    );
  }

  Widget _buildMessageList() {
    SocketService().seenMessage(
      widget.roomId,
      _selfAccount!.displayName ?? '',
    );

    final List<Message> messageList = _reversedListMessage.toList();

    return AnimatedList(
      key: _listKey,
      controller: _scrollController,
      reverse: true,
      itemBuilder: (context, index, animation) {
        return SizeTransition(
          sizeFactor: animation,
          child: MimaMessage(
            currentMessage: messageList[index],
            nextMessage:
                index < messageList.length - 1 ? messageList[index + 1] : null,
            previousMessage: index > 0 ? messageList[index - 1] : null,
          ),
        );
      },
      initialItemCount: _reversedListMessage.length,
    );
  }

  Widget _buildBottomBar() {
    return Row(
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
          onPressed: _onTapImageButton,
          icon: MimaIcon(
            svgIcon: AppIcons.getIcon(AppIcons.photoIcon),
          ),
        ),
        Expanded(
          child: MimaTextField(
            controller: _messageController,
            isDense: true,
            style: context.appTextTheme.bodyMedium,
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
          onPressed: _onSendPressed,
          icon: MimaIcon(
            svgIcon: AppIcons.getIcon(AppIcons.sendIcon),
          ),
        ),
      ],
    );
  }

  Widget _buildTextingWidget(
    bool hasData,
    bool isTextingEvent,
    String displayName,
  ) {
    return MimaShimmer(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 8.w,
          vertical: 2.h,
        ),
        child: Row(
          spacing: 5.0,
          children: hasData && isTextingEvent
              ? [
                  MimaText(
                    text: '$displayName ${AppStrings.isTyping}',
                    style: context.appTextTheme.bodyMedium,
                  ),
                  MimaIcon(
                    svgIcon: AppIcons.getIcon(
                      AppIcons.instantMessageIcon,
                    ),
                    size: 14.sp,
                  ),
                ]
              : [],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    _messageController = TextEditingController();
    _scrollController = ScrollController();
    _bottomScrollController = ScrollController();
    _dragController = DraggableScrollableController();
    _partnerTextingAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _roomCubit = RoomCubit();

    _roomCubit.getRoomByRoomId(widget.roomId);
    AppCubits.chatCubit.getChatHistory(roomId: widget.roomId);

    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _roomCubit.close();
    _bottomScrollController.dispose();
    _dragController.dispose();
    _messageController.dispose();
    _scrollController.dispose();
    _partnerTextingAnimationController.dispose();
    _typingTimer?.cancel();
    _stopTypingTimer?.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _roomCubit.blocListener(
      listener: _detailChatListener,
      child: _roomCubit.blocBuilder(
        builder: (context, roomState) => Scaffold(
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
                    onPressed: () => context.go(InstantMessageScreen.location),
                    icon: MimaIcon(
                      svgIcon: AppIcons.getIcon(AppIcons.backIcon),
                    ),
                  ),
                  MimaAvatar(
                    avatarUrl: _opponentAccount?.avatarUrl,
                  ),
                  _buildOpponentName(),
                  MimaIconButton(
                    onPressed: () => context.go(InstantMessageScreen.location),
                    icon: MimaIcon(
                      svgIcon: AppIcons.getIcon(AppIcons.optionIcon),
                    ),
                  ),
                ],
              ),
            ),
          ),
          body: StreamBuilder<List<Message>>(
            stream: AppCubits.chatCubit.messageController.stream,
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
                        left: 8.w,
                        right: 8.w,
                      ),
                      child: StreamBuilder<Message>(
                        stream: AppCubits.messageCubit.messageController.stream,
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            _reversedListMessage.insert(0, snapshot.data!);
                            _listKey.currentState?.insertItem(
                              0,
                              duration: AppConstants.messageDuration,
                            );
                          }

                          return _buildMessageList();
                        },
                      ),
                    ),
                  ),
                  StreamBuilder<BaseState<Map<String, String>>>(
                    stream: AppCubits.socketEventCubit.stream,
                    builder: (context, snapshot) {
                      bool hasData =
                          snapshot.data?.value['fromPartner']?.isNotEmpty ==
                              true;
                      bool isTextingEvent = snapshot.data?.value['event'] ==
                          SocketEvents.partnerTextingMessage;
                      bool isSeenEvent = snapshot.data?.value['event'] ==
                          SocketEvents.partnerSeenMessage;

                      if (hasData && isTextingEvent) {
                        _partnerTextingAnimationController.forward();
                      } else {
                        _partnerTextingAnimationController.reverse();
                      }

                      return SizeTransition(
                        sizeFactor: CurvedAnimation(
                          parent: _partnerTextingAnimationController,
                          curve: AppConstants.mainAppAnimationCurve,
                        ),
                        child: _buildTextingWidget(
                          hasData,
                          isTextingEvent,
                          snapshot.data?.value['fromPartner'].toString() ?? '',
                        ),
                      );
                    },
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
                    child: _buildBottomBar(),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
