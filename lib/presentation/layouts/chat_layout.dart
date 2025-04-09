import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/presentation/screens/chat/contact_screen/contact_screen.dart';
import 'package:mima_flutter/presentation/screens/chat/instant_message_screen/instant_message_screen.dart';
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
  final double _bottomAppBarHeight = 60;
  final double _appbarHeight = 120;

  @override
  Widget build(BuildContext context) {
    String currentRoute =
        GoRouter.of(context).routeInformationProvider.value.uri.toString();
    bool isInstantMessageRoute = currentRoute == InstantMessageScreen.pathName;
    bool isContactRoute = currentRoute == ContactScreen.pathName;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(_appbarHeight),
        child: Container(
          height: _appbarHeight,
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColor.black),
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                bottom: 8.0,
                left: 16.0,
                child: MimaText(
                  text: AppStrings.instantMessage,
                  style: context.appTextTheme.headlineMedium,
                ),
              ),
              Positioned(
                bottom: 8.0,
                right: 16.0,
                child: MimaIconButton(
                  onPressed: () {
                    context.push(InstantMessageScreen.pathName);
                  },
                  icon: const MimaIcon(
                    svgIcon: AppIcons.newMessageIcon,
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
            color: AppColor.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                MimaIconButton(
                  onPressed: () => context.push(InstantMessageScreen.pathName),
                  icon: MimaIcon(
                    svgIcon: AppIcons.instantMessageIcon,
                    color:
                        isInstantMessageRoute ? AppColor.black : AppColor.grey,
                  ),
                ),
                MimaIconButton(
                  onPressed: () => context.push(ContactScreen.pathName),
                  icon: MimaIcon(
                    svgIcon: AppIcons.userIcon,
                    color: isContactRoute ? AppColor.black : AppColor.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
