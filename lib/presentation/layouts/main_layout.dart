import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/icons.dart';
import 'package:mima_flutter/core/constants/images.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/core/mixins/app_mixin.dart';
import 'package:mima_flutter/presentation/cubit/app_cubits.dart';
import 'package:mima_flutter/presentation/layouts/bottom_appbar_painter.dart';
import 'package:mima_flutter/presentation/screens/chat/instant_message_screen/instant_message_screen.dart';
import 'package:mima_flutter/presentation/screens/home/home_screen/home_screen.dart';
import 'package:mima_flutter/presentation/screens/home/search_screen/search_screen.dart';
import 'package:mima_flutter/presentation/screens/notification/notification_screen/notification_screen.dart';
import 'package:mima_flutter/presentation/screens/post/add_post_screen/add_post_screen.dart';
import 'package:mima_flutter/presentation/screens/post/saved_post_screen/saved_post_screen.dart';
import 'package:mima_flutter/presentation/screens/profile/profile_screen/profile_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_icon_button/mima_icon_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_icon/mima_icon.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key, required this.child});

  final Widget child;

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> with AppMixin {
  final double _bottomAppBarHeight = 60.h;
  final double _appbarHeight = 100.h;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String currentRoute = GoRouter.of(context).state.path.toString();
    bool isHomeRoute = currentRoute == HomeScreen.path;
    bool isProfileRoute = currentRoute == ProfileScreen.path;
    bool isNotificationRoute = currentRoute == NotificationScreen.path;
    bool isSavedPostRoute = currentRoute == SavedPostScreen.path;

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
              AnimatedPositioned(
                curve: AppConstants.mainAppAnimationCurve,
                duration: AppConstants.appBarAnimationDuration,
                bottom: 8.h,
                left: !isProfileRoute
                    ? 16.w
                    : MediaQuery.sizeOf(context).width / 2 - 65,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 10.w,
                  children: [
                    Image.asset(
                      AppImages.logo,
                      width: 40.0,
                      height: 40.0,
                    ),
                    MimaText(
                      text: AppStrings.mima,
                      style: context.appTextTheme.headlineMedium,
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 8.h,
                right: 16.w,
                child: AnimatedOpacity(
                  curve: AppConstants.mainAppAnimationCurve,
                  duration: AppConstants.mainAppAnimationDuration,
                  opacity: !isProfileRoute ? 1.0 : 0.0,
                  child: Row(
                    spacing: 10.w,
                    children: [
                      IgnorePointer(
                        ignoring: isProfileRoute,
                        child: MimaIconButton(
                          onPressed: () => context.push(SearchScreen.location),
                          icon: MimaIcon(
                            svgIcon: AppIcons.getIcon(AppIcons.searchIcon),
                          ),
                        ),
                      ),
                      IgnorePointer(
                        ignoring: isProfileRoute,
                        child: MimaIconButton(
                          onPressed: () {
                            context.push(InstantMessageScreen.location);
                          },
                          icon: MimaIcon(
                            svgIcon:
                                AppIcons.getIcon(AppIcons.instantMessageIcon),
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
      body: Container(child: widget.child),
      bottomNavigationBar: Stack(
        children: [
          CustomPaint(
            size: Size(double.infinity, _bottomAppBarHeight),
            painter: BottomAppBarPainter(context),
          ),
          BottomAppBar(
            padding: EdgeInsets.zero,
            shape: const CircularNotchedRectangle(),
            notchMargin: 8.0,
            height: _bottomAppBarHeight,
            color: context.primary,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                MimaIconButton(
                  onPressed: () {
                    if (isHomeRoute) {
                      AppCubits.listPostCubit.getAllPost();

                      AppCubits.currentPostIndex.add(0);
                    }

                    context.go(HomeScreen.location);
                  },
                  icon: MimaIcon(
                    svgIcon: AppIcons.getIcon(AppIcons.homeIcon),
                    color: isHomeRoute ? context.secondary : AppColor.grey,
                  ),
                ),
                MimaIconButton(
                  onPressed: () => context.go(SavedPostScreen.location),
                  icon: MimaIcon(
                    svgIcon: AppIcons.getIcon(AppIcons.savedPostIcon),
                    color: isSavedPostRoute ? context.secondary : AppColor.grey,
                  ),
                ),
                48.horizontalSpace,
                MimaIconButton(
                  onPressed: () => context.go(NotificationScreen.location),
                  icon: MimaIcon(
                    svgIcon: AppIcons.getIcon(AppIcons.notificationIcon),
                    color:
                        isNotificationRoute ? context.secondary : AppColor.grey,
                  ),
                ),
                MimaIconButton(
                  onPressed: () {
                    context.go(
                      ProfileScreen.location,
                      extra: currentAccountId,
                    );
                  },
                  icon: MimaIcon(
                    svgIcon: AppIcons.getIcon(AppIcons.userIcon),
                    color: isProfileRoute ? context.secondary : AppColor.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: context.primary,
        shape: CircleBorder(
          side: BorderSide(color: context.secondary, width: 1.0),
        ),
        onPressed: () => context.push(AddPostScreen.location),
        child: MimaIcon(svgIcon: AppIcons.getIcon(AppIcons.addIcon)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
