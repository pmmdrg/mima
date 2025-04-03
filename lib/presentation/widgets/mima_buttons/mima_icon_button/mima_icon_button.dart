import 'package:flutter/material.dart';

class MimaIconButton extends StatelessWidget {
  const MimaIconButton({
    super.key,
    required this.onPressed,
    required this.icon,
    this.color,
    this.padding,
  });

  final VoidCallback? onPressed;
  final Widget icon;
  final Color? color;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: padding ?? const EdgeInsets.all(4.0),
        color: color,
        child: icon,
      ),
    );
  }
}
