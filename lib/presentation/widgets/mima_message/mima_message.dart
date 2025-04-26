import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/extensions/date_time_extension.dart';
import 'package:mima_flutter/core/networks/services/socket_service.dart';
import 'package:mima_flutter/domain/entities/message/message.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class MimaMessage extends StatelessWidget {
  const MimaMessage({super.key, required this.data, required this.index});

  final List<Message> data;
  final int index;

  Message get currentMessage => data[index];
  bool get isSelfMessage =>
      currentMessage.sender?.accountId == SocketService().currentAccountId;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (currentMessage.text?.isNotEmpty == true)
          Row(
            spacing: 10.w,
            mainAxisAlignment:
                isSelfMessage ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: currentMessage.text?.isEmpty == true &&
                    currentMessage.createdAt == null
                ? []
                : isSelfMessage
                    ? _buildMessageAndSentTime(context).reversed.toList()
                    : _buildMessageAndSentTime(context),
          ),
      ],
    );
  }

  List<Widget> _buildMessageAndSentTime(BuildContext context) {
    return [
      Container(
        margin: EdgeInsets.symmetric(vertical: 1.h),
        padding: EdgeInsets.symmetric(
          vertical: 5.w,
          horizontal: 8.h,
        ),
        decoration: !isSelfMessage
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
          style: context.appTextTheme.bodySmall?.copyWith(
            color: !isSelfMessage ? context.secondary : context.primary,
          ),
        ),
      ),
      MimaText(
        text: data[index].createdAt.formatMessageTime(),
        style: context.appTextTheme.labelSmall?.copyWith(color: AppColor.grey),
      )
    ];
  }

  BorderRadius _getBorderRadius() {
    BorderRadius borderRadius = BorderRadius.circular(10.r);

    if (!isSelfMessage) {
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
        return borderRadius.copyWith(
          topLeft: Radius.circular(10.r),
          bottomLeft: Radius.circular(10.r),
        );
      } else if (index < data.length - 1 &&
          data[index + 1].sender?.accountId ==
              SocketService().currentAccountId) {
        return borderRadius.copyWith(
          topLeft: Radius.circular(10.r),
        );
      } else if (index > 0 &&
          data[index - 1].sender?.accountId ==
              SocketService().currentAccountId) {
        return borderRadius.copyWith(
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
    }

    return borderRadius;
  }
}
