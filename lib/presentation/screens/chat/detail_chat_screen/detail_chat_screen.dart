// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:mima_flutter/core/constants/colors.dart';
// import 'package:mima_flutter/core/constants/icons.dart';
// import 'package:mima_flutter/core/constants/strings.dart';
// import 'package:mima_flutter/core/extensions/build_context_extension.dart';
// import 'package:mima_flutter/core/extensions/date_time_extension.dart';
// import 'package:mima_flutter/core/networks/services/socket_service.dart';
// import 'package:mima_flutter/domain/entities/account.dart';
// import 'package:mima_flutter/domain/entities/message.dart';
// import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
// import 'package:mima_flutter/presentation/cubit/base_state.dart';
// import 'package:mima_flutter/presentation/cubit/chat_cubit/chat_cubit.dart';
// import 'package:mima_flutter/presentation/widgets/mima_avatar/mima_avatar.dart';
// import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
// import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
// import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';
// import 'package:mima_flutter/presentation/widgets/mima_text_field/mima_text_field.dart';
//
// class DetailChatScreen extends StatefulWidget {
//   static const String path = '/detail_chat';
//   static const String location = '/detail_chat';
//
//   const DetailChatScreen({super.key, required this.roomId});
//
//   final String roomId;
//
//   @override
//   State<DetailChatScreen> createState() => _DetailChatScreenState();
// }
//
// class _DetailChatScreenState extends State<DetailChatScreen> {
//   final double _appbarHeight = 100.h;
//   late ScrollController _scrollController;
//   late TextEditingController _messageController;
//   Timer? _typingTimer;
//
//   void _onTextChanged(String value) {
//     if (_typingTimer?.isActive ?? false) _typingTimer?.cancel();
//
//     _typingTimer = Timer(const Duration(milliseconds: 200), () {
//       if (value.isNotEmpty) {
//         SocketService().textingMessage(
//           widget.roomId,
//         );
//       }
//     });
//   }
//
//   BorderRadius _getBorderRadius(List<Message> listMessage, int index) {
//     BorderRadius borderRadius = BorderRadius.circular(10.r);
//
//     if (listMessage[index].sender.accountId == widget.withAccountId) {
//       borderRadius = borderRadius.copyWith(
//         topLeft: Radius.circular(2.r),
//         bottomLeft: Radius.circular(2.r),
//       );
//
//       if (index < listMessage.length - 1 &&
//           listMessage[index + 1].from != widget.withUserId &&
//           index > 0 &&
//           listMessage[index - 1].from != widget.withUserId) {
//         return borderRadius.copyWith(
//           topLeft: Radius.circular(10.r),
//           bottomLeft: Radius.circular(10.r),
//         );
//       } else if (index < listMessage.length - 1 &&
//           listMessage[index + 1].from != widget.withUserId) {
//         return borderRadius.copyWith(
//           topLeft: Radius.circular(10.r),
//         );
//       } else if (index > 0 &&
//           listMessage[index - 1].from != widget.withUserId) {
//         return borderRadius.copyWith(
//           bottomLeft: Radius.circular(10.r),
//         );
//       }
//
//       if (index == 0) {
//         borderRadius = borderRadius.copyWith(
//           bottomLeft: Radius.circular(10.r),
//         );
//       }
//
//       if (index == listMessage.length - 1) {
//         borderRadius = borderRadius.copyWith(
//           topLeft: Radius.circular(10.r),
//         );
//       }
//     } else {
//       borderRadius = borderRadius.copyWith(
//         topRight: Radius.circular(2.r),
//         bottomRight: Radius.circular(2.r),
//       );
//
//       if (index < listMessage.length - 1 &&
//           listMessage[index + 1].from == widget.withUserId &&
//           index > 0 &&
//           listMessage[index - 1].from == widget.withUserId) {
//         borderRadius = borderRadius.copyWith(
//           topRight: Radius.circular(10.r),
//           bottomRight: Radius.circular(10.r),
//         );
//       } else if (index < listMessage.length - 1 &&
//           listMessage[index + 1].from == widget.withUserId) {
//         borderRadius = borderRadius.copyWith(
//           topRight: Radius.circular(10.r),
//         );
//       } else if (index > 0 &&
//           listMessage[index - 1].from == widget.withUserId) {
//         borderRadius = borderRadius.copyWith(
//           bottomRight: Radius.circular(10.r),
//         );
//       }
//
//       if (index == 0) {
//         borderRadius = borderRadius.copyWith(
//           bottomRight: Radius.circular(10.r),
//         );
//       }
//
//       if (index == listMessage.length - 1) {
//         borderRadius = borderRadius.copyWith(
//           topRight: Radius.circular(10.r),
//         );
//       }
//     }
//
//     return borderRadius;
//   }
//
//   void _onScroll() {}
//
//   @override
//   void initState() {
//     super.initState();
//
//     _messageController = TextEditingController();
//     _scrollController = ScrollController();
//
//     _scrollController.addListener(_onScroll);
//
//     context.read<ChatCubit>().getChatHistory(roomId: widget.roomId);
//     context.read<AccountCubit>().getAccountByUserId(widget.withUserId);
//   }
//
//   @override
//   void dispose() {
//     _messageController.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(_appbarHeight),
//         child: Container(
//           padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
//           height: _appbarHeight,
//           decoration: BoxDecoration(
//             border: Border(
//               bottom: BorderSide(color: context.secondary),
//             ),
//           ),
//           child: BlocBuilder<AccountCubit, BaseState<Account?>>(
//               builder: (context, state) {
//             return Row(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               spacing: 10.w,
//               children: [
//                 MimaIconButton(
//                   onPressed: () => context.pop(),
//                   icon: MimaIcon(
//                     svgIcon: AppIcons.getIcon(AppIcons.backIcon),
//                   ),
//                 ),
//                 MimaAvatar(
//                   avatarUrl: state.value?.avatarUrl,
//                 ),
//                 Expanded(
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       MimaText(
//                           text: state.value?.displayName ??
//                               AppStrings.unknownUser),
//                       MimaText(
//                         text:
//                             '@${state.value?.username ?? AppStrings.unknownUsername}',
//                         style: context.appTextTheme.labelSmall
//                             ?.copyWith(color: AppColor.grey),
//                       ),
//                     ],
//                   ),
//                 ),
//                 MimaIconButton(
//                   onPressed: () {
//                     SocketService().leaveRoom(widget.roomId);
//                     context.pop();
//                   },
//                   icon: MimaIcon(
//                     svgIcon: AppIcons.getIcon(AppIcons.optionIcon),
//                   ),
//                 ),
//               ],
//             );
//           }),
//         ),
//       ),
//       body: BlocBuilder<ChatCubit, BaseState<List<Message>>>(
//         builder: (context, state) {
//           final List<Message> reversedListMessage =
//               state.value.reversed.toList();
//
//           return Column(
//             children: [
//               Expanded(
//                 child: Padding(
//                   padding: EdgeInsets.only(left: 8.w, right: 8.w, bottom: 4.h),
//                   child: ListView.builder(
//                     reverse: true,
//                     itemBuilder: (context, index) {
//                       final List<Widget> rowItems = [
//                         Container(
//                           margin: EdgeInsets.symmetric(vertical: 1.h),
//                           padding: EdgeInsets.symmetric(
//                             vertical: 5.w,
//                             horizontal: 8.h,
//                           ),
//                           decoration: reversedListMessage[index].from ==
//                                   widget.withUserId
//                               ? BoxDecoration(
//                                   color: context.primary,
//                                   border: Border.all(
//                                     color: context.secondary,
//                                     width: 1.0,
//                                   ),
//                                   borderRadius: _getBorderRadius(
//                                       reversedListMessage, index),
//                                 )
//                               : BoxDecoration(
//                                   color: context.secondary,
//                                   borderRadius: _getBorderRadius(
//                                       reversedListMessage, index),
//                                 ),
//                           child: MimaText(
//                             text: reversedListMessage[index].text,
//                             style: context.appTextTheme.bodySmall?.copyWith(
//                               color: reversedListMessage[index].from ==
//                                       widget.withUserId
//                                   ? context.secondary
//                                   : context.primary,
//                             ),
//                           ),
//                         ),
//                         MimaText(
//                           text: reversedListMessage[index]
//                               .createdAt
//                               .formatMessageTime(),
//                           style: context.appTextTheme.labelSmall
//                               ?.copyWith(color: AppColor.grey),
//                         ),
//                       ];
//
//                       return Row(
//                         spacing: 10.w,
//                         mainAxisAlignment:
//                             reversedListMessage[index].from != widget.withUserId
//                                 ? MainAxisAlignment.end
//                                 : MainAxisAlignment.start,
//                         children:
//                             reversedListMessage[index].from != widget.withUserId
//                                 ? rowItems.reversed.toList()
//                                 : rowItems,
//                       );
//                     },
//                     itemCount: state.value.length,
//                   ),
//                 ),
//               ),
//               Container(
//                 padding: EdgeInsets.only(
//                   bottom: 20.h,
//                   left: 12.w,
//                   right: 12.w,
//                   top: 5.h,
//                 ),
//                 decoration: BoxDecoration(
//                   border: Border(
//                     top: BorderSide(
//                       width: 1.0,
//                       color: context.secondary,
//                     ),
//                   ),
//                 ),
//                 child: Row(
//                   spacing: 10.w,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     MimaIconButton(
//                       onPressed: null,
//                       icon: MimaIcon(
//                         svgIcon: AppIcons.getIcon(AppIcons.addIcon),
//                       ),
//                     ),
//                     MimaIconButton(
//                       onPressed: null,
//                       icon: MimaIcon(
//                         svgIcon: AppIcons.getIcon(AppIcons.photoIcon),
//                       ),
//                     ),
//                     Expanded(
//                       child: MimaTextField(
//                         controller: _messageController,
//                         isDense: true,
//                         style: context.appTextTheme.bodySmall,
//                         hintText: 'Aa',
//                         minLines: 1,
//                         maxLines: 5,
//                         contentPadding: EdgeInsets.symmetric(
//                           horizontal: 12.w,
//                           vertical: 7.h,
//                         ),
//                         onChanged: _onTextChanged,
//                       ),
//                     ),
//                     MimaIconButton(
//                       onPressed: () {
//                         if (_messageController.text.isNotEmpty) {
//                           context.read<ChatCubit>().sendMessage(
//                                 roomId: widget.roomId,
//                                 to: widget.withUserId,
//                                 text: _messageController.text,
//                               );
//
//                           _messageController.clear();
//                         }
//                       },
//                       icon: MimaIcon(
//                         svgIcon: AppIcons.getIcon(AppIcons.sendIcon),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
