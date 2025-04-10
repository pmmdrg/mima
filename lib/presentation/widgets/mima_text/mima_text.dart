import 'package:flutter/material.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';

class MimaText extends StatelessWidget {
  const MimaText({
    super.key,
    required this.text,
    this.maxLines,
    this.overflow,
    this.style,
    this.textAlign,
  });

  final String text;
  final TextStyle? style;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign ?? TextAlign.center,
      maxLines: maxLines,
      overflow: overflow,
      style: style ??
          context.appTextTheme.bodyMedium?.copyWith(
            color: context.secondary,
          ),
    );
  }
}
