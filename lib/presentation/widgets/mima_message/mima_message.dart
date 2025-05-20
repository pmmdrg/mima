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

class MimaMessage extends StatefulWidget {
  const MimaMessage({
    super.key,
    required this.currentMessage,
    this.previousMessage,
    this.nextMessage,
  });

  final Message currentMessage;
  final Message? previousMessage, nextMessage;

  @override
  State<MimaMessage> createState() => _MimaMessageState();
}

class _MimaMessageState extends State<MimaMessage> {
  bool showTime = false;

  bool _isSelfMessage(Message? message) =>
      message?.sender?.accountId == SocketService().currentAccountId;

  int _differenceInMinute() {
    if (widget.currentMessage.createdAt != null &&
        widget.nextMessage?.createdAt != null) {
      return widget.currentMessage.createdAt!
          .difference(widget.nextMessage!.createdAt!)
          .inMinutes;
    }

    return -1;
  }

  List<Widget> _buildMessageAndSentTime(BuildContext context) {
    return [
      Column(
        crossAxisAlignment: _isSelfMessage(widget.currentMessage)
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          if (widget.currentMessage.text?.isNotEmpty == true)
            Container(
              margin: EdgeInsets.symmetric(vertical: 1.h),
              padding: EdgeInsets.symmetric(
                vertical: 5.h,
                horizontal: 8.w,
              ),
              decoration: BoxDecoration(
                color: !_isSelfMessage(widget.currentMessage)
                    ? context.primary
                    : context.secondary,
                border: !_isSelfMessage(widget.currentMessage)
                    ? Border.all(
                        color: context.secondary,
                        width: 1.0,
                      )
                    : null,
                borderRadius: _getBorderRadius(),
              ),
              child: MimaText(
                text: widget.currentMessage.text!,
                style: context.appTextTheme.bodyMedium?.copyWith(
                  color: !_isSelfMessage(widget.currentMessage)
                      ? context.secondary
                      : context.primary,
                ),
              ),
            ),
          if (widget.currentMessage.files?.isNotEmpty == true)
            Container(
              margin: EdgeInsets.symmetric(vertical: 1.h),
              child: Column(
                spacing: 2.h,
                children: widget.currentMessage.files!.map((file) {
                  return GestureDetector(
                    onTap: () => context.push(
                      ViewFullImageScreen.location,
                      extra: file,
                    ),
                    child: Hero(
                      tag: '${HeroTags.fullImage}_$file',
                      child: Container(
                        constraints: BoxConstraints(
                          maxHeight: 200.h,
                          maxWidth: 250.w,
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
      _differenceInMinute() > 5 || showTime
          ? MimaText(
              text: widget.currentMessage.createdAt.formatMessageTime(),
              style: context.appTextTheme.labelSmall?.copyWith(
                fontSize: 10.sp,
                color: AppColor.grey,
              ),
            )
          : const SizedBox()
    ];
  }

  EdgeInsetsGeometry _getPadding() {
    EdgeInsets padding = EdgeInsets.zero;

    if (_isSelfMessage(widget.currentMessage)) {
      if (!_isSelfMessage(widget.nextMessage)) {
        padding = padding.copyWith(top: 4.0);
      }

      if (!_isSelfMessage(widget.previousMessage)) {
        padding = padding.copyWith(bottom: 4.0);
      }
    } else {
      if (_isSelfMessage(widget.nextMessage)) {
        padding = padding.copyWith(top: 4.0);
      }

      if (_isSelfMessage(widget.previousMessage)) {
        padding = padding.copyWith(bottom: 4.0);
      }
    }

    return padding;
  }

  BorderRadius _getBorderRadius() {
    BorderRadius borderRadius = BorderRadius.circular(10.r);

    if (!_isSelfMessage(widget.currentMessage)) {
      borderRadius = borderRadius.copyWith(
        topLeft: Radius.circular(2.r),
        bottomLeft: Radius.circular(2.r),
      );

      if (_isSelfMessage(widget.nextMessage)) {
        borderRadius = borderRadius.copyWith(
          topLeft: Radius.circular(10.r),
        );
      }

      if (_isSelfMessage(widget.previousMessage)) {
        borderRadius = borderRadius.copyWith(
          bottomLeft: Radius.circular(10.r),
        );
      }

      if (widget.previousMessage == null) {
        borderRadius = borderRadius.copyWith(
          bottomLeft: Radius.circular(10.r),
        );
      }

      if (widget.nextMessage == null) {
        borderRadius = borderRadius.copyWith(
          topLeft: Radius.circular(10.r),
        );
      }

      if (widget.currentMessage.files?.isNotEmpty == true) {
        borderRadius = borderRadius.copyWith(
          bottomLeft: Radius.circular(2.r),
        );
      }
    } else {
      borderRadius = borderRadius.copyWith(
        topRight: Radius.circular(2.r),
        bottomRight: Radius.circular(2.r),
      );

      if (!_isSelfMessage(widget.nextMessage)) {
        borderRadius = borderRadius.copyWith(
          topRight: Radius.circular(10.r),
        );
      }

      if (!_isSelfMessage(widget.previousMessage)) {
        borderRadius = borderRadius.copyWith(
          bottomRight: Radius.circular(10.r),
        );
      }

      if (widget.previousMessage == null) {
        borderRadius = borderRadius.copyWith(
          bottomRight: Radius.circular(10.r),
        );
      }

      if (widget.nextMessage == null) {
        borderRadius = borderRadius.copyWith(
          topRight: Radius.circular(10.r),
        );
      }

      if (widget.currentMessage.files?.isNotEmpty == true) {
        borderRadius = borderRadius.copyWith(
          bottomRight: Radius.circular(2.r),
        );
      }
    }

    return borderRadius;
  }

  @override
  Widget build(BuildContext context) {
    return widget.currentMessage.text?.isNotEmpty == true ||
            widget.currentMessage.files?.isNotEmpty == true
        ? GestureDetector(
            onTap: () => setState(() {
              showTime = !showTime;
            }),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: _getPadding(),
              child: Row(
                spacing: 10.w,
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: _isSelfMessage(widget.currentMessage)
                    ? MainAxisAlignment.end
                    : MainAxisAlignment.start,
                children: _isSelfMessage(widget.currentMessage)
                    ? _buildMessageAndSentTime(context).reversed.toList()
                    : _buildMessageAndSentTime(context),
              ),
            ),
          )
        : const SizedBox();
  }
}
