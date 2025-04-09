import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/hero_tags.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/domain/entities/post.dart';
import 'package:mima_flutter/presentation/screens/media/view_full_image_screen/view_full_image_screen.dart';
import 'package:mima_flutter/presentation/screens/profile/profile_screen/profile_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';
import 'package:mima_flutter/routes/routes.dart';

class PostCard extends StatefulWidget {
  const PostCard({super.key, required this.postInfo});

  final Post postInfo;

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
    double screenWidth = MediaQuery.sizeOf(context).width;
    double screenHeight = MediaQuery.sizeOf(context).height;

    return Container(
      constraints: BoxConstraints(maxHeight: screenHeight / 1.2),
      width: screenWidth - 24.w,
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 10.w,
                children: [
                  Container(
                    height: 40.h,
                    width: 40.w,
                    padding: EdgeInsets.all(
                      _postInfo.account.avatarUrl.isNotEmpty ? 2.0 : 5.0,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(color: context.secondary),
                    ),
                    child: ClipOval(
                      child: _postInfo.account.avatarUrl.isNotEmpty
                          ? Image.network(
                              _postInfo.account.avatarUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const MimaIcon(
                                svgIcon: AppIcons.userIcon,
                              ),
                            )
                          : const MimaIcon(svgIcon: AppIcons.userIcon),
                    ),
                  ),
                  InkWell(
                    onTap: () => context.push(
                      ProfileScreen.pathName,
                      extra: _postInfo.account.accountId,
                    ),
                    child: MimaText(
                      text: _postInfo.account.displayName,
                      style: context.appTextTheme.titleMedium,
                    ),
                  ),
                ],
              ),
              MimaIconButton(
                onPressed: () {},
                icon: const MimaIcon(svgIcon: AppIcons.optionIcon),
              ),
            ],
          ),
          MimaText(
            text: widget.postInfo.content,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          widget.postInfo.imageUrl.isNotEmpty
              ? GestureDetector(
                  onTap: () => context.push(
                    ViewFullImageScreen.pathName,
                    extra: widget.postInfo.imageUrl,
                  ),
                  child: Hero(
                    tag: HeroTags.fullImage,
                    child: Container(
                      constraints: BoxConstraints(
                        maxHeight: screenHeight / 2.4,
                        maxWidth: double.infinity,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        image: DecorationImage(
                          image: NetworkImage(widget.postInfo.imageUrl),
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
                icon: const MimaIcon(svgIcon: AppIcons.saveIcon),
              ),
              Row(
                children: [
                  MimaIconButton(
                    onPressed: () {},
                    icon: const MimaIcon(svgIcon: AppIcons.repostIcon),
                  ),
                  MimaIconButton(
                    onPressed: () => _showModalBottomSheet(
                      Routes().context,
                      [
                        User(
                          userId: '1',
                          username: 'thaylock',
                          displayName: 'Tom Haylock',
                          avatarUrl: 'https://example.com',
                        ),
                        User(
                          userId: '2',
                          username: 'docturf',
                          displayName: 'Docturf',
                          avatarUrl: 'https://example.com',
                        ),
                        User(
                          userId: '3',
                          username: 'Racing',
                          displayName: 'Racing.com',
                          avatarUrl: 'https://example.com',
                        ),
                      ],
                    ),
                    icon: const MimaIcon(svgIcon: AppIcons.commentIcon),
                  ),
                  MimaIconButton(
                    onPressed: () {},
                    icon: const MimaIcon(svgIcon: AppIcons.heartIcon),
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  void _showModalBottomSheet(BuildContext context, List<User> otherUsers) {
    Map<String, bool> selectedUsersMap = {};
    List<String> selectedUserIds = [];

    for (final user in otherUsers) {
      selectedUsersMap[user.userId ?? ''] = true;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(
                        visualDensity: const VisualDensity(
                          horizontal: VisualDensity.minimumDensity,
                        ),
                        iconSize: 24.0,
                        constraints: const BoxConstraints(
                          maxHeight: 24.0,
                          maxWidth: 24.0,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: () => context.pop(),
                        icon: const MimaIcon(svgIcon: AppIcons.cancelIcon),
                      ),
                      const SizedBox(width: 12.0),
                      const Text(
                        'Replying to',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      selectedUserIds.addAll(
                        selectedUsersMap.entries
                            .where((entry) => entry.value == true)
                            .map((entry) => entry.key)
                            .toList(),
                      );

                      // Call API or something here when finished selecting users

                      context.pop();
                    },
                    style: const ButtonStyle(
                      elevation: WidgetStatePropertyAll(0),
                      backgroundColor: WidgetStatePropertyAll(Colors.lightBlue),
                    ),
                    child: const Text(
                      'Done',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              ReplyUserItem(
                user: User(
                  userId: '',
                  username: 'EddieWilson0',
                  displayName: 'Eddie',
                  avatarUrl:
                      'https://hips.hearstapps.com/hmg-prod/images/gilbert_stuart_williamstown_portrait_of_george_washington_promo.jpg?resize=1200:*',
                ),
                disable: true,
              ),
              const Divider(),
              const SizedBox(height: 12.0),
              const Text(
                'Others in this conversation',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: otherUsers.length,
                itemBuilder: (_, index) => ReplyUserItem(
                  user: otherUsers[index],
                  isChecked:
                      selectedUsersMap[otherUsers[index].userId ?? ''] ?? true,
                  onCheckedChange: (checked) =>
                      selectedUsersMap[otherUsers[index].userId ?? ''] =
                          checked ?? true,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ReplyUserItem extends StatefulWidget {
  const ReplyUserItem({
    super.key,
    required this.user,
    this.isChecked = true,
    this.disable,
    this.onCheckedChange,
  });

  final User user;
  final bool isChecked;
  final bool? disable;
  final ValueChanged<bool?>? onCheckedChange;

  @override
  State<ReplyUserItem> createState() => _ReplyUserItemState();
}

class _ReplyUserItemState extends State<ReplyUserItem> {
  late bool isChecked;

  @override
  void initState() {
    super.initState();
    isChecked = widget.isChecked;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ClipOval(
                child: widget.user.avatarUrl != null
                    ? Image.network(
                        widget.user.avatarUrl!,
                        height: 40,
                        width: 40,
                        errorBuilder: (_, __, ___) {
                          return Container(
                            decoration: const BoxDecoration(
                              color: Colors.lightBlue,
                            ),
                            height: 40,
                            width: 40,
                            child: const Icon(
                              Icons.person,
                              color: Colors.white,
                            ),
                          );
                        },
                      )
                    : Container(
                        decoration: const BoxDecoration(
                          color: Colors.lightBlue,
                        ),
                        height: 40,
                        width: 40,
                        child: const Icon(Icons.person, color: Colors.white),
                      ),
              ),
              const SizedBox(width: 8.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.user.displayName ?? 'Unknown User',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '@${widget.user.username}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          CustomCheckBox(
            value: isChecked,
            disable: widget.disable,
            onChanged: (checked) {
              setState(() {
                isChecked = checked ?? false;
              });
              if (widget.onCheckedChange != null) {
                widget.onCheckedChange!(checked);
              }
            },
          ),
        ],
      ),
    );
  }
}

class CustomCheckBox extends StatefulWidget {
  const CustomCheckBox({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 24.0,
    this.disable,
  });

  final bool value;
  final ValueChanged<bool?> onChanged;
  final double? size;
  final bool? disable;

  @override
  State<CustomCheckBox> createState() => _CustomCheckBoxState();
}

class _CustomCheckBoxState extends State<CustomCheckBox> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.disable ?? false
          ? null
          : () => widget.onChanged(!widget.value),
      child: Container(
        height: widget.size,
        width: widget.size,
        decoration: BoxDecoration(
          border: widget.disable ?? false
              ? null
              : Border.all(color: Colors.lightBlue),
          borderRadius: BorderRadius.circular(5.0),
          color: widget.value && (widget.disable ?? false)
              ? Colors.lightBlue.withValues(alpha: 0.3)
              : widget.value
                  ? Colors.lightBlue
                  : Colors.white,
        ),
        child: Center(
          child: widget.value
              ? const Icon(Icons.check, color: Colors.white, size: 18.0)
              : null,
        ),
      ),
    );
  }
}

class User {
  final String? userId;
  final String? username;
  final String? displayName;
  final String? avatarUrl;

  User({
    this.userId,
    this.username,
    this.displayName,
    this.avatarUrl,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        userId: json['user_id'],
        username: json['username'],
        displayName: json['display_name'],
        avatarUrl: json['avatar_url'],
      );

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'username': username,
        'display_name': displayName,
        'avatar_url': avatarUrl,
      };
}
