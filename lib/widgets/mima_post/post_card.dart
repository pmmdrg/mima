import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/configs/themes.dart';
import 'package:mima_flutter/constants/colors.dart';
import 'package:mima_flutter/constants/hero_tags.dart';
import 'package:mima_flutter/constants/icons.dart';
import 'package:mima_flutter/models/post_model.dart';
import 'package:mima_flutter/routes/routes.dart';
import 'package:mima_flutter/screens/profile_screen/profile_screen.dart';
import 'package:mima_flutter/screens/view_full_image_screen/view_full_image_screen.dart';
import 'package:mima_flutter/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/widgets/mima_text/mima_text.dart';

class PostCard extends StatefulWidget {
  const PostCard({super.key, required this.postInfo});

  final PostModel postInfo;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late PostModel _postInfo;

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
      constraints: BoxConstraints(
        maxHeight: screenHeight - 280.0,
      ),
      width: screenWidth - 24.0,
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColor.black,
        ),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 10.0,
                children: [
                  Container(
                    height: 40.0,
                    width: 40.0,
                    padding: EdgeInsets.all(
                      _postInfo.account?.avatarUrl != null ? 2.0 : 5.0,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.0),
                      border: Border.all(color: AppColor.black),
                    ),
                    child: ClipOval(
                      child: _postInfo.account?.avatarUrl != null
                          ? Image.network(
                              _postInfo.account!.avatarUrl!,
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
                  ),
                  InkWell(
                    onTap: () {
                      context.push(
                        ProfileScreen.pathName,
                        extra: _postInfo.account?.accountId,
                      );
                    },
                    child: MimaText(
                      text: _postInfo.account?.displayName ?? 'Unknown User',
                      style: AppTheme.appTextTheme.titleMedium,
                    ),
                  ),
                ],
              ),
              MimaIconButton(
                onPressed: () {},
                icon: const MimaIcon(
                  svgIcon: AppIcons.optionIcon,
                ),
              ),
            ],
          ),
          MimaText(
            text: widget.postInfo.content ?? '',
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8.0),
          widget.postInfo.imageUrl != null
              ? GestureDetector(
                  onTap: () {
                    context.push(ViewFullImageScreen.pathName,
                        extra: widget.postInfo.imageUrl);
                  },
                  child: Hero(
                    tag: HeroTags.fullImage,
                    child: Container(
                      constraints: const BoxConstraints(
                        maxHeight: 420,
                        maxWidth: double.infinity,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.0),
                        image: DecorationImage(
                          image: NetworkImage(
                            widget.postInfo.imageUrl!,
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                )
              : const SizedBox(),
          const SizedBox(height: 8.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MimaIconButton(
                onPressed: () {},
                icon: const MimaIcon(
                  svgIcon: AppIcons.saveIcon,
                ),
              ),
              Row(
                children: [
                  MimaIconButton(
                    onPressed: () {},
                    icon: const MimaIcon(
                      svgIcon: AppIcons.repostIcon,
                    ),
                  ),
                  MimaIconButton(
                    onPressed: () {
                      _showModalBottomSheet(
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
                      );
                    },
                    icon: const MimaIcon(
                      svgIcon: AppIcons.commentIcon,
                    ),
                  ),
                  MimaIconButton(
                    onPressed: () {},
                    icon: const MimaIcon(
                      svgIcon: AppIcons.heartIcon,
                    ),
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
          padding: const EdgeInsets.only(
            top: 16.0,
            left: 16.0,
            right: 16.0,
          ),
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
                        onPressed: () {
                          context.pop();
                        },
                        icon: const MimaIcon(
                          svgIcon: AppIcons.cancelIcon,
                        ),
                      ),
                      const SizedBox(
                        width: 12.0,
                      ),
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
                      selectedUserIds.addAll(selectedUsersMap.entries
                          .where((entry) => entry.value == true)
                          .map((entry) => entry.key)
                          .toList());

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
              const SizedBox(
                height: 12.0,
              ),
              const Text(
                'Others in this conversation',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: otherUsers.length,
                itemBuilder: (context, index) {
                  return ReplyUserItem(
                    user: otherUsers[index],
                    isChecked:
                        selectedUsersMap[otherUsers[index].userId ?? ''] ??
                            true,
                    onCheckedChange: (checked) {
                      selectedUsersMap[otherUsers[index].userId ?? ''] =
                          checked ?? true;
                    },
                  );
                },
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
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                        ),
                      ),
              ),
              const SizedBox(
                width: 8.0,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.user.displayName ?? 'Unknown User',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '@${widget.user.username}',
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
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
          : () {
              widget.onChanged(!widget.value);
            },
      child: Container(
        height: widget.size,
        width: widget.size,
        decoration: BoxDecoration(
          border: widget.disable ?? false
              ? null
              : Border.all(color: Colors.lightBlue),
          borderRadius: BorderRadius.circular(5.0),
          color: widget.value && (widget.disable ?? false)
              ? Colors.lightBlue.withValues(
                  alpha: 0.3,
                )
              : widget.value
                  ? Colors.lightBlue
                  : Colors.white,
        ),
        child: Center(
          child: widget.value
              ? const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 18.0,
                )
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
