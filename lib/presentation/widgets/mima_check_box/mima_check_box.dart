import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';

class MimaCheckBox extends StatefulWidget {
  const MimaCheckBox({
    super.key,
    required this.value,
    required this.onChanged,
    this.size,
    this.color,
  });

  final bool value;
  final ValueChanged<bool?>? onChanged;
  final double? size;
  final Color? color;

  @override
  State<MimaCheckBox> createState() => _MimaCheckBoxState();
}

class _MimaCheckBoxState extends State<MimaCheckBox> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.onChanged != null) {
          widget.onChanged!(widget.value);
        }
      },
      child: Container(
        height: widget.size ?? 24.0,
        width: widget.size ?? 24.0,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.r),
          border: Border.all(
            color: context.secondary,
          ),
        ),
        child: widget.value
            ? MimaIcon(svgIcon: AppIcons.getIcon(AppIcons.checkIcon))
            : null,
      ),
    );
  }
}
