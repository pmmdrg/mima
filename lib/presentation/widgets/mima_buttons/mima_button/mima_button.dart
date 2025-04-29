import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';

class MimaButton extends StatelessWidget {
  const MimaButton({
    super.key,
    this.child,
    this.onPressed,
    this.variant = MimaButtonVariant.filled,
    this.backgroundColor,
    this.borderColor,
    this.height,
    this.width,
    this.borderRadius,
  }) : assert(
          !(backgroundColor != null && variant != MimaButtonVariant.filled),
          'Only variant filled can use backgroundColor',
        );

  final Widget? child;
  final VoidCallback? onPressed;
  final MimaButtonVariant? variant;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? height;
  final double? width;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColor.transparent,
      child: Ink(
        height: height?.h,
        width: width?.w,
        decoration: BoxDecoration(
          color: variant == MimaButtonVariant.filled
              ? backgroundColor ?? context.secondary
              : AppColor.transparent,
          border: Border.all(color: borderColor ?? context.secondary),
          borderRadius: borderRadius ?? BorderRadius.circular(5.r),
        ),
        child: InkWell(
          onTap: onPressed,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}

enum MimaButtonVariant { filled, outlined }
