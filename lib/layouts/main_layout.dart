import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/configs/themes.dart';
import 'package:mima_flutter/constants/colors.dart';
import 'package:mima_flutter/constants/icons.dart';
import 'package:mima_flutter/constants/other_constants.dart';
import 'package:mima_flutter/layouts/bottom_appbar_painter.dart';
import 'package:mima_flutter/screens/add_post_screen/add_post_screen.dart';
import 'package:mima_flutter/screens/home_screen/home_screen.dart';
import 'package:mima_flutter/screens/instant_message_screen/instant_message_screen.dart';
import 'package:mima_flutter/screens/notification_screen/notification_screen.dart';
import 'package:mima_flutter/screens/profile_screen/profile_screen.dart';
import 'package:mima_flutter/screens/saved_post_screen/saved_post_screen.dart';
import 'package:mima_flutter/screens/search_screen/search_screen.dart';
import 'package:mima_flutter/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/widgets/mima_text/mima_text.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key, required this.child});

  final Widget child;

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  final double _bottomAppBarHeight = 60;
  final double _appbarHeight = 100;

  @override
  Widget build(BuildContext context) {
    String currentRoute =
        GoRouter.of(context).routeInformationProvider.value.uri.toString();
    bool isHomeRoute = currentRoute == HomeScreen.pathName;
    bool isProfileRoute = currentRoute == ProfileScreen.pathName;
    bool isNotificationRoute = currentRoute == NotificationScreen.pathName;
    bool isSavedPostRoute = currentRoute == SavedPostScreen.pathName;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(_appbarHeight),
        child: Container(
          height: _appbarHeight,
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: AppColor.black,
              ),
            ),
          ),
          child: Stack(
            children: [
              AnimatedPositioned(
                curve: AppConstants.mainAppAnimationCurve,
                duration: AppConstants.appBarAnimationDuration,
                bottom: 8.0,
                left: !isProfileRoute
                    ? 8.0
                    : MediaQuery.sizeOf(context).width / 2 - 65,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/logo.png',
                      width: 45,
                      height: 45,
                    ),
                    MimaText(
                      text: 'Mima',
                      style: AppTheme.appTextTheme.headlineMedium,
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 8.0,
                right: 8.0,
                child: AnimatedOpacity(
                  curve: AppConstants.mainAppAnimationCurve,
                  duration: AppConstants.mainAppAnimationDuration,
                  opacity: !isProfileRoute ? 1.0 : 0.0,
                  child: Row(
                    children: [
                      IgnorePointer(
                        ignoring: isProfileRoute,
                        child: MimaIconButton(
                          onPressed: () {
                            context.push(SearchScreen.pathName);
                          },
                          icon: const MimaIcon(
                            svgIcon: AppIcons.searchIcon,
                          ),
                        ),
                      ),
                      IgnorePointer(
                        ignoring: isProfileRoute,
                        child: MimaIconButton(
                          onPressed: () {
                            context.push(InstantMessageScreen.pathName);
                          },
                          icon: const MimaIcon(
                            svgIcon: AppIcons.instantMessageIcon,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Container(
        // margin: const EdgeInsets.all(12.0),
        child: widget.child,
      ),
      bottomNavigationBar: Stack(
        children: [
          CustomPaint(
            size: Size(double.infinity, _bottomAppBarHeight),
            painter: BottomAppBarPainter(),
          ),
          BottomAppBar(
            padding: EdgeInsets.zero,
            shape: const CircularNotchedRectangle(),
            notchMargin: 8.0,
            height: _bottomAppBarHeight,
            color: AppColor.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                MimaIconButton(
                  onPressed: () {
                    context.push(HomeScreen.pathName);
                  },
                  icon: MimaIcon(
                    svgIcon: AppIcons.homeIcon,
                    color: isHomeRoute ? AppColor.black : AppColor.grey,
                  ),
                ),
                MimaIconButton(
                  onPressed: () {
                    context.push(SavedPostScreen.pathName);
                  },
                  icon: MimaIcon(
                    svgIcon: AppIcons.savedPostIcon,
                    color: isSavedPostRoute ? AppColor.black : AppColor.grey,
                  ),
                ),
                const SizedBox(
                  width: 48,
                ),
                MimaIconButton(
                  onPressed: () {
                    context.push(NotificationScreen.pathName);
                  },
                  icon: MimaIcon(
                    svgIcon: AppIcons.notificationIcon,
                    color: isNotificationRoute ? AppColor.black : AppColor.grey,
                  ),
                ),
                MimaIconButton(
                  onPressed: () {
                    context.push(
                      ProfileScreen.pathName,
                      extra: AppConstants.currentUserId,
                    );
                  },
                  icon: MimaIcon(
                    svgIcon: AppIcons.userIcon,
                    color: isProfileRoute ? AppColor.black : AppColor.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.white,
        shape: const CircleBorder(
          side: BorderSide(
            color: AppColor.black,
            width: 1,
          ),
        ),
        onPressed: () {
          context.push(AddPostScreen.pathName);
        },
        child: const MimaIcon(
          svgIcon: AppIcons.addIcon,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
