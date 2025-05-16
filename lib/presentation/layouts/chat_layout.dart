import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/presentation/screens/chat/contact_screen/contact_screen.dart';
import 'package:mima_flutter/presentation/screens/chat/instant_message_screen/instant_message_screen.dart';
import 'package:mima_flutter/presentation/screens/home/home_screen/home_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class ChatLayout extends StatefulWidget {
  const ChatLayout({super.key, required this.child});

  final Widget child;

  @override
  State<ChatLayout> createState() => _ChatLayoutState();
}

class _ChatLayoutState extends State<ChatLayout> {
  final double _bottomAppBarHeight = 50.h;
  final double _appbarHeight = 120.h;

  @override
  Widget build(BuildContext context) {
    String currentRoute = GoRouter.of(context).state.path.toString();
    bool isInstantMessageRoute = currentRoute == InstantMessageScreen.path;
    bool isContactRoute = currentRoute == ContactScreen.path;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(_appbarHeight),
        child: Container(
          height: _appbarHeight,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: context.secondary),
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                bottom: 8.h,
                left: 16.w,
                child: MimaText(
                  text: isInstantMessageRoute
                      ? AppStrings.instantMessage
                      : AppStrings.contact,
                  style: context.appTextTheme.headlineMedium,
                ),
              ),
              Positioned(
                bottom: 8.h,
                right: 16.w,
                child: MimaIconButton(
                  onPressed: () {
                    context.go(HomeScreen.location);
                  },
                  icon: MimaIcon(
                    svgIcon: AppIcons.getIcon(AppIcons.homeIcon),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Container(child: widget.child),
      bottomNavigationBar: Stack(
        children: [
          BottomAppBar(
            padding: EdgeInsets.zero,
            height: _bottomAppBarHeight,
            color: context.primary,
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: context.secondary,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  MimaIconButton(
                    onPressed: () => context.go(InstantMessageScreen.location),
                    icon: MimaIcon(
                      svgIcon: AppIcons.getIcon(AppIcons.instantMessageIcon),
                      color: isInstantMessageRoute
                          ? context.secondary
                          : AppColor.grey,
                    ),
                  ),
                  MimaIconButton(
                    onPressed: () => context.go(ContactScreen.location),
                    icon: MimaIcon(
                      svgIcon: AppIcons.getIcon(AppIcons.userIcon),
                      color: isContactRoute ? context.secondary : AppColor.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
