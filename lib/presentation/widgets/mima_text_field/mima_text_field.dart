import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';

class MimaTextField extends StatefulWidget {
  const MimaTextField({
    super.key,
    this.controller,
    this.hintText,
    this.borderWidth = 1.0,
    this.borderColor,
    this.focusedBorderColor,
    this.borderRadius,
    this.contentPadding,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText,
  });

  final TextEditingController? controller;
  final String? hintText;
  final double borderWidth;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool? obscureText;

  @override
  State<MimaTextField> createState() => _MimaTextFieldState();
}

class _MimaTextFieldState extends State<MimaTextField> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: widget.obscureText ?? false,
      style: context.appTextTheme.bodyMedium,
      controller: widget.controller,
      decoration: InputDecoration(
        prefixIcon: widget.prefixIcon,
        prefixIconColor: context.secondary,
        suffixIcon: widget.suffixIcon,
        suffixIconColor: context.secondary,
        hintText: widget.hintText,
        contentPadding: widget.contentPadding,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: widget.borderColor ?? context.secondary,
            width: widget.borderWidth,
          ),
          borderRadius: widget.borderRadius?.r ?? BorderRadius.circular(12.r),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: widget.borderColor ?? context.secondary,
            width: widget.borderWidth + 1.0,
          ),
          borderRadius: widget.borderRadius?.r ?? BorderRadius.circular(12.r),
        ),
      ),
    );
  }
}
