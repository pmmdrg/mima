import 'package:flutter/material.dart';
import 'package:mima_flutter/constants/colors.dart';
import 'package:mima_flutter/constants/icons.dart';
import 'package:mima_flutter/widgets/mima_icon/mima_icon.dart';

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
      padding: EdgeInsets.all(
        avatarUrl != null ? 2.0 : 5.0,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size != null ? size! / 2 : 20.0),
        border: Border.all(color: AppColor.black),
      ),
      child: ClipOval(
        child: avatarUrl != null
            ? Image.network(
                avatarUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return const MimaIcon(
                    svgIcon: AppIcons.userIcon,
                  );
                },
              )
            : const MimaIcon(
                svgIcon: AppIcons.userIcon,
              ),
      ),
    );
  }
}
