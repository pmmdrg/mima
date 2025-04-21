import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/hero_tags.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:photo_view/photo_view.dart';

class ViewFullImageScreen extends StatelessWidget {
  static const String path = '/view_full_image';
  static const String location = '/view_full_image';

  const ViewFullImageScreen({super.key, required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColor.black.withValues(alpha: 0.7),
      child: Stack(
        children: [
          Center(
            child: Hero(
              tag: HeroTags.fullImage,
              child: PhotoView(
                imageProvider: NetworkImage(imageUrl),
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 3,
              ),
            ),
          ),
          Positioned(
            top: 70.0,
            left: 12.0,
            child: MimaIconButton(
              onPressed: () => context.pop(),
              icon: MimaIcon(
                svgIcon: AppIcons.getIcon(AppIcons.cancelIcon),
                color: AppColor.white,
              ),
            ),
          ),
          Positioned(
            top: 70.0,
            right: 12.0,
            child: MimaIconButton(
              onPressed: () {},
              icon: MimaIcon(
                svgIcon: AppIcons.getIcon(AppIcons.optionIcon),
                color: AppColor.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
