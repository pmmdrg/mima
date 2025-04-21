import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/strings.dart';
import 'package:mima_flutter/core/extensions/build_context_extension.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/screens/home/home_screen/home_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_avatar/mima_avatar.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_button/mima_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_card/mima_card.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class ProfileScreen extends StatefulWidget {
  static const String path = '/profile';
  static const String location = '/profile';

  const ProfileScreen({super.key, required this.accountId});

  final String accountId;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late TabController _tabController;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);

    context.read<AccountCubit>().getAccountByAccountId(widget.accountId);
  }

  @override
  void dispose() {
    _tabController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return PopScope(
      onPopInvokedWithResult: (_, __) => context.go(HomeScreen.location),
      child: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverAppBar(
            automaticallyImplyLeading: false,
            collapsedHeight: 200.h,
            expandedHeight: 200.h,
            flexibleSpace: BlocBuilder<AccountCubit, BaseState<Account?>>(
              builder: (context, state) {
                return MimaCard(
                  height: 200.h,
                  margin: const EdgeInsets.all(10.0),
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 30.h,
                  ),
                  borderRadius: BorderRadius.circular(15.r),
                  child: Column(
                    spacing: 12.h,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            spacing: 4.h,
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MimaText(
                                  text: state.value?.displayName ??
                                      AppStrings.unknownUser,
                                  style: context.appTextTheme.titleMedium),
                              MimaText(
                                text:
                                    '@${state.value?.username ?? AppStrings.unknownUsername}',
                                style: context.appTextTheme.labelSmall
                                    ?.copyWith(color: AppColor.grey),
                              ),
                              MimaText(
                                text: state.value?.biography ?? '-',
                              ),
                            ],
                          ),
                          MimaAvatar(
                            avatarUrl: state.value?.avatarUrl,
                            size: 70.0,
                          ),
                        ],
                      ),
                      Row(
                        spacing: 10.w,
                        children: [
                          state.value?.accountId ==
                                  context
                                      .read<AuthCubit>()
                                      .state
                                      .value
                                      .accountId
                              ? MimaButton(
                                  width: 120.0,
                                  variant: MimaButtonVariant.outlined,
                                  onPressed: () {},
                                  child: MimaText(text: AppStrings.editProfile),
                                )
                              : MimaButton(
                                  width: 120.0,
                                  variant: MimaButtonVariant.filled,
                                  onPressed: () {},
                                  child: MimaText(
                                    text: AppStrings.follow,
                                    style: TextStyle(color: context.primary),
                                  ),
                                ),
                          MimaButton(
                            width: 120.0,
                            variant: MimaButtonVariant.outlined,
                            onPressed: () {},
                            child: const Center(
                              child: MimaText(text: 'Liked Posts'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverPersistentHeaderDelegate(
              tabBar: TabBar(
                controller: _tabController,
                indicatorColor: AppColor.black,
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorPadding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                ),
                indicatorAnimation: TabIndicatorAnimation.elastic,
                dividerColor: AppColor.grey,
                tabs: <Tab>[
                  Tab(child: MimaText(text: AppStrings.follower)),
                  Tab(child: MimaText(text: AppStrings.following)),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            ListView.builder(
              itemBuilder: (_, __) => Container(
                height: 40,
              ),
              itemCount: 50,
            ),
            ListView.builder(
              itemBuilder: (_, __) => Container(
                height: 40,
              ),
              itemCount: 50,
            ),
          ],
        ),
      ),
    );
  }
}

class _SliverPersistentHeaderDelegate extends SliverPersistentHeaderDelegate {
  _SliverPersistentHeaderDelegate({required this.tabBar});

  final TabBar tabBar;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(child: tabBar);
  }

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
