import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/hero_tags.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/extensions/date_time_extension.dart';
import 'package:mima_flutter/domain/entities/post/post.dart';
import 'package:mima_flutter/presentation/screens/media/view_full_image_screen/view_full_image_screen.dart';
import 'package:mima_flutter/presentation/screens/profile/profile_screen/profile_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class PostCard extends StatefulWidget {
  const PostCard({super.key, required this.postInfo, this.collapsed});

  final Post postInfo;
  final bool? collapsed;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late Post _postInfo;

  @override
  void initState() {
    super.initState();

    _postInfo = widget.postInfo;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: context.screenHeight / 1.2),
      width: context.screenWidth - 24.w,
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        border: Border.all(color: context.secondary),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        spacing: 8.h,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  spacing: 10.w,
                  children: [
                    Container(
                      height: 32.h,
                      width: 32.w,
                      padding: EdgeInsets.all(
                        _postInfo.account?.avatarUrl?.isNotEmpty == true
                            ? 2.0
                            : 5.0,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(color: context.secondary),
                      ),
                      child: ClipOval(
                        child: _postInfo.account?.avatarUrl?.isNotEmpty == true
                            ? Image.network(
                                _postInfo.account!.avatarUrl!,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => MimaIcon(
                                  svgIcon: AppIcons.getIcon(AppIcons.userIcon),
                                ),
                              )
                            : MimaIcon(
                                svgIcon: AppIcons.getIcon(AppIcons.userIcon),
                              ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => context.push(
                        ProfileScreen.location,
                        extra: _postInfo.account?.accountId,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MimaText(
                            text: _postInfo.account?.displayName ??
                                AppStrings.unknownUser,
                            style: context.appTextTheme.titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          MimaText(
                            text:
                                '@${_postInfo.account?.username ?? AppStrings.unknownUsername}',
                            style: context.appTextTheme.bodySmall
                                ?.copyWith(color: AppColor.grey),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: MimaText(
                        text: _postInfo.createdAt
                            .formatDifference(DateTime.now()),
                        textAlign: TextAlign.end,
                        style: context.appTextTheme.labelSmall
                            ?.copyWith(color: AppColor.grey),
                      ),
                    ),
                  ],
                ),
              ),
              MimaIconButton(
                onPressed: () {},
                icon: MimaIcon(svgIcon: AppIcons.getIcon(AppIcons.optionIcon)),
              ),
            ],
          ),
          widget.collapsed ?? true
              ? MimaText(
                  textAlign: TextAlign.start,
                  text: widget.postInfo.content ?? '',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                )
              : SingleChildScrollView(
                  child: MimaText(
                    textAlign: TextAlign.start,
                    text: widget.postInfo.content ?? '',
                  ),
                ),
          widget.postInfo.imageUrl?.isNotEmpty == true
              ? GestureDetector(
                  onTap: () => context.push(
                    ViewFullImageScreen.location,
                    extra: widget.postInfo.imageUrl,
                  ),
                  child: Hero(
                    tag: '${HeroTags.fullImage}_${widget.postInfo.postId}',
                    child: Container(
                      constraints: BoxConstraints(
                        maxHeight: context.screenHeight / 2.4,
                        maxWidth: double.infinity,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        image: DecorationImage(
                          image: NetworkImage(widget.postInfo.imageUrl!),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                )
              : const SizedBox(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MimaIconButton(
                onPressed: () {},
                icon: MimaIcon(svgIcon: AppIcons.getIcon(AppIcons.saveIcon)),
              ),
              Row(
                spacing: 12.w,
                children: [
                  Row(
                    spacing: 2.w,
                    children: [
                      MimaIconButton(
                        onPressed: () {},
                        icon: MimaIcon(
                            svgIcon: AppIcons.getIcon(AppIcons.repostIcon)),
                      ),
                      MimaText(
                        text: _postInfo.repostCount.toString(),
                        style: context.appTextTheme.labelSmall
                            ?.copyWith(color: AppColor.grey),
                      ),
                    ],
                  ),
                  Row(
                    spacing: 2.w,
                    children: [
                      MimaIconButton(
                        onPressed: () {},
                        icon: MimaIcon(
                            svgIcon: AppIcons.getIcon(AppIcons.commentIcon)),
                      ),
                      MimaText(
                        text: _postInfo.commentCount.toString(),
                        style: context.appTextTheme.labelSmall
                            ?.copyWith(color: AppColor.grey),
                      ),
                    ],
                  ),
                  Row(
                    spacing: 2.w,
                    children: [
                      MimaIconButton(
                        onPressed: () {},
                        icon: MimaIcon(
                            svgIcon: AppIcons.getIcon(AppIcons.heartIcon)),
                      ),
                      MimaText(
                        text: _postInfo.likeCount.toString(),
                        style: context.appTextTheme.labelSmall
                            ?.copyWith(color: AppColor.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
