import 'package:flutter/material.dart';
import 'package:mima_flutter/core/constants/colors.dart';

class MimaIconButton extends StatelessWidget {
  const MimaIconButton(
      {super.key, required this.onPressed, required this.icon, this.color});

  final VoidCallback? onPressed;
  final Widget icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: icon,
      color: color ?? AppColor.black,
    );
  }
}
