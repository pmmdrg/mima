import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/constants/colors.dart';
import 'package:mima_flutter/constants/hero_tags.dart';
import 'package:mima_flutter/constants/icons.dart';
import 'package:mima_flutter/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/widgets/mima_icon/mima_icon.dart';
import 'package:photo_view/photo_view.dart';

class ViewFullImageScreen extends StatelessWidget {
  const ViewFullImageScreen({super.key, required this.imageUrl});

  static const String pathName = '/view_full_image';
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColor.black.withValues(
        alpha: 0.7,
      ),
      child: Stack(
        children: [
          Center(
            child: Hero(
              tag: HeroTags.fullImage,
              child: PhotoView(
                imageProvider: NetworkImage(
                  imageUrl,
                ),
                minScale: PhotoViewComputedScale.contained,
                maxScale: PhotoViewComputedScale.covered * 3,
              ),
            ),
          ),
          Positioned(
            top: 70.0,
            left: 12.0,
            child: MimaIconButton(
              onPressed: () {
                context.pop();
              },
              icon: const MimaIcon(
                svgIcon: AppIcons.cancelIcon,
                color: AppColor.white,
              ),
            ),
          ),
          Positioned(
            top: 70.0,
            right: 12.0,
            child: MimaIconButton(
              onPressed: () {},
              icon: const MimaIcon(
                svgIcon: AppIcons.optionIcon,
                color: AppColor.white,
              ),
            ),
          )
        ],
      ),
    );
  }
}
