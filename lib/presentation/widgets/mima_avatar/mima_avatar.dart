import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';

class MimaAvatar extends StatelessWidget {
  const MimaAvatar({
    super.key,
    this.avatarUrl,
    this.size,
  });

  final String? avatarUrl;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size ?? 40.0,
      width: size ?? 40.0,
      padding: EdgeInsets.all(avatarUrl?.isNotEmpty == true ? 2.0 : 8.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size != null ? size! / 2 : 20.r),
        border: Border.all(color: context.secondary),
      ),
      child: ClipOval(
        child: avatarUrl != null
            ? Image.network(
                avatarUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => MimaIcon(
                  svgIcon: AppIcons.getIcon(AppIcons.userIcon),
                ),
              )
            : MimaIcon(
                svgIcon: AppIcons.getIcon(AppIcons.userIcon),
              ),
      ),
    );
  }
}
