import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class MimaToast extends StatefulWidget {
  const MimaToast({super.key, required this.message});

  final String message;

  @override
  State<MimaToast> createState() => _MimaToastState();
}

class _MimaToastState extends State<MimaToast> {
  double _opacity = 0;

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration.zero, () {
      setState(() {
        _opacity = 1;
      });
    });

    Future.delayed(
        AppConstants.toastDuration - AppConstants.mainAppAnimationDuration, () {
      setState(() {
        _opacity = 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 80.h),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: IgnorePointer(
          child: AnimatedOpacity(
            opacity: _opacity,
            duration: AppConstants.mainAppAnimationDuration,
            child: Material(
              color: AppColor.transparent,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.h),
                decoration: BoxDecoration(
                  color: context.secondary,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: MimaText(
                  text: widget.message,
                  style: context.appTextTheme.labelSmall
                      ?.copyWith(color: context.primary),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
