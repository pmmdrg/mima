import 'package:flutter/material.dart';
import 'package:mima_flutter/constants/colors.dart';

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
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8.0,
          vertical: 2.0,
        ),
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: variant == MimaButtonVariant.filled
              ? backgroundColor ?? AppColor.black
              : AppColor.transparent,
          border: Border.all(
            color: borderColor ?? AppColor.black,
          ),
          borderRadius: borderRadius ?? BorderRadius.circular(5.0),
        ),
        child: child,
      ),
    );
  }
}

enum MimaButtonVariant { filled, outlined }
