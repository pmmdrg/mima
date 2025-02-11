import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mima_flutter/constants/colors.dart';

class MimaIcon extends StatelessWidget {
  const MimaIcon({
    super.key,
    this.icon,
    this.svgIcon,
    this.size = 28,
    this.color,
  }) : assert(
          icon != null || svgIcon != null,
          'Must provide icon or svgIcon',
        );

  final IconData? icon;
  final String? svgIcon;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return svgIcon != null
        ? SvgPicture.asset(
            svgIcon!,
            width: size,
            height: size,
            colorFilter: ColorFilter.mode(
              color ?? AppColor.black,
              BlendMode.srcIn,
            ),
          )
        : Icon(
            icon,
            size: size,
            color: color ?? AppColor.black,
          );
  }
}
