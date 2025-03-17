import 'package:flutter/material.dart';
import 'package:mima_flutter/core/constants/colors.dart';

class MimaCard extends StatelessWidget {
  const MimaCard({
    super.key,
    this.margin,
    this.padding,
    this.borderColor,
    this.borderRadius,
    this.boxShadow,
    this.height,
    this.width,
    this.child,
  });

  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final Color? borderColor;
  final BorderRadiusGeometry? borderRadius;
  final List<BoxShadow>? boxShadow;
  final double? height;
  final double? width;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        border: Border.all(color: borderColor ?? AppColor.black),
        boxShadow: boxShadow ??
            <BoxShadow>[
              const BoxShadow(
                color: AppColor.grey,
                blurRadius: 8.0,
                blurStyle: BlurStyle.outer,
              ),
            ],
      ),
      child: child,
    );
  }
}
