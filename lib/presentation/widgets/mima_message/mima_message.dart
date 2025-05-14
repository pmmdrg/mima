import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/hero_tags.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/extensions/date_time_extension.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/domain/entities/message/message.dart';
import 'package:mima_flutter/presentation/screens/media/view_full_image_screen/view_full_image_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class MimaMessage extends StatelessWidget {
  const MimaMessage({super.key, required this.data, required this.index});

  final List<Message> data;
  final int index;

  Message get currentMessage => data[index];

  bool get _isSelfMessage =>
      currentMessage.sender?.accountId == SocketService().currentAccountId;

  List<Widget> _buildMessageAndSentTime(BuildContext context) {
    return [
      Column(
        crossAxisAlignment:
            _isSelfMessage ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          if (currentMessage.text?.isNotEmpty == true)
            Container(
              margin: EdgeInsets.symmetric(vertical: 1.h),
              padding: EdgeInsets.symmetric(
                vertical: 5.h,
                horizontal: 8.w,
              ),
              decoration: !_isSelfMessage
                  ? BoxDecoration(
                      color: context.primary,
                      border: Border.all(
                        color: context.secondary,
                        width: 1.0,
                      ),
                      borderRadius: _getBorderRadius(),
                    )
                  : BoxDecoration(
                      color: context.secondary,
                      borderRadius: _getBorderRadius(),
                    ),
              child: MimaText(
                text: data[index].text!,
                style: context.appTextTheme.bodyMedium?.copyWith(
                  color: !_isSelfMessage ? context.secondary : context.primary,
                ),
              ),
            ),
          if (currentMessage.files?.isNotEmpty == true)
            Container(
              margin: EdgeInsets.symmetric(vertical: 1.h),
              child: Column(
                children: currentMessage.files!.map((file) {
                  return GestureDetector(
                    onTap: () => context.push(
                      ViewFullImageScreen.location,
                      extra: file,
                    ),
                    child: Hero(
                      tag: '${HeroTags.fullImage}_$file',
                      child: Container(
                        constraints: const BoxConstraints(
                          maxHeight: 200.0,
                          maxWidth: 300.0,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: _getBorderRadius(),
                          image: DecorationImage(
                            image: NetworkImage(file),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
      MimaText(
        text: data[index].createdAt.formatMessageTime(),
        style: context.appTextTheme.labelSmall?.copyWith(
          fontSize: 10.sp,
          color: AppColor.grey,
        ),
      )
    ];
  }

  BorderRadius _getBorderRadius() {
    BorderRadius borderRadius = BorderRadius.circular(10.r);

    if (!_isSelfMessage) {
      borderRadius = borderRadius.copyWith(
        topLeft: Radius.circular(2.r),
        bottomLeft: Radius.circular(2.r),
      );

      if (index < data.length - 1 &&
          data[index + 1].sender?.accountId ==
              SocketService().currentAccountId &&
          index > 0 &&
          data[index - 1].sender?.accountId ==
              SocketService().currentAccountId) {
        borderRadius = borderRadius.copyWith(
          topLeft: Radius.circular(10.r),
          bottomLeft: Radius.circular(10.r),
        );
      } else if (index < data.length - 1 &&
          data[index + 1].sender?.accountId ==
              SocketService().currentAccountId) {
        borderRadius = borderRadius.copyWith(
          topLeft: Radius.circular(10.r),
        );
      } else if (index > 0 &&
          data[index - 1].sender?.accountId ==
              SocketService().currentAccountId) {
        borderRadius = borderRadius.copyWith(
          bottomLeft: Radius.circular(10.r),
        );
      }

      if (index == 0) {
        borderRadius = borderRadius.copyWith(
          bottomLeft: Radius.circular(10.r),
        );
      }

      if (index == data.length - 1) {
        borderRadius = borderRadius.copyWith(
          topLeft: Radius.circular(10.r),
        );
      }

      if (currentMessage.files?.isNotEmpty == true) {
        borderRadius = borderRadius.copyWith(
          bottomLeft: Radius.circular(2.r),
        );
      }
    } else {
      borderRadius = borderRadius.copyWith(
        topRight: Radius.circular(2.r),
        bottomRight: Radius.circular(2.r),
      );

      if (index < data.length - 1 &&
          data[index + 1].sender?.accountId !=
              SocketService().currentAccountId &&
          index > 0 &&
          data[index - 1].sender?.accountId !=
              SocketService().currentAccountId) {
        borderRadius = borderRadius.copyWith(
          topRight: Radius.circular(10.r),
          bottomRight: Radius.circular(10.r),
        );
      } else if (index < data.length - 1 &&
          data[index + 1].sender?.accountId !=
              SocketService().currentAccountId) {
        borderRadius = borderRadius.copyWith(
          topRight: Radius.circular(10.r),
        );
      } else if (index > 0 &&
          data[index - 1].sender?.accountId !=
              SocketService().currentAccountId) {
        borderRadius = borderRadius.copyWith(
          bottomRight: Radius.circular(10.r),
        );
      }

      if (index == 0) {
        borderRadius = borderRadius.copyWith(
          bottomRight: Radius.circular(10.r),
        );
      }

      if (index == data.length - 1) {
        borderRadius = borderRadius.copyWith(
          topRight: Radius.circular(10.r),
        );
      }

      if (currentMessage.files?.isNotEmpty == true) {
        borderRadius = borderRadius.copyWith(
          bottomRight: Radius.circular(2.r),
        );
      }
    }

    return borderRadius;
  }

  @override
  Widget build(BuildContext context) {
    return currentMessage.text?.isNotEmpty == true ||
            currentMessage.files?.isNotEmpty == true
        ? Row(
            spacing: 10.w,
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: _isSelfMessage
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            children: _isSelfMessage
                ? _buildMessageAndSentTime(context).reversed.toList()
                : _buildMessageAndSentTime(context),
          )
        : const SizedBox();
  }
}
