import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mima_flutter/core/configs/themes.dart';
import 'package:mima_flutter/core/constants/colors.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/domain/entities/account.dart';
import 'package:mima_flutter/presentation/cubit/account_cubit/account_cubit.dart';
import 'package:mima_flutter/presentation/cubit/base_state.dart';
import 'package:mima_flutter/presentation/cubit/post_cubit/post_cubit.dart';
import 'package:mima_flutter/presentation/screens/home/home_screen/home_screen.dart';
import 'package:mima_flutter/presentation/widgets/mima_avatar/mima_avatar.dart';
import 'package:mima_flutter/presentation/widgets/mima_buttons/mima_button/mima_button.dart';
import 'package:mima_flutter/presentation/widgets/mima_card/mima_card.dart';
import 'package:mima_flutter/presentation/widgets/mima_text/mima_text.dart';

class ProfileScreen extends StatefulWidget {
  static const String pathName = '/profile';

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
      onPopInvokedWithResult: (_, __) => context.go(HomeScreen.pathName),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ListPostCubit()),
          BlocProvider(create: (_) => AccountCubit()),
        ],
        child: NestedScrollView(
          headerSliverBuilder: (context, _) => [
            SliverAppBar(
              automaticallyImplyLeading: false,
              collapsedHeight: 200.0,
              expandedHeight: 200.0,
              flexibleSpace: BlocBuilder<AccountCubit, BaseState<Account?>>(
                builder: (context, state) {
                  return MimaCard(
                    height: 200.0,
                    margin: const EdgeInsets.all(10.0),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15.0,
                      vertical: 30.0,
                    ),
                    borderRadius: BorderRadius.circular(15.0),
                    child: Column(
                      spacing: 12.0,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              spacing: 4.0,
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MimaText(
                                    text: state.initialState?.displayName ??
                                        'Unknown User',
                                    style: AppTheme.appTextTheme.titleMedium),
                                MimaText(
                                  text:
                                      '@${state.initialState?.username ?? 'unknown.user'}',
                                  style: const TextStyle(color: AppColor.grey),
                                ),
                                MimaText(
                                  text: state.initialState?.biography ?? '-',
                                ),
                              ],
                            ),
                            MimaAvatar(
                              avatarUrl: state.initialState?.avatarUrl,
                              size: 70.0,
                            ),
                          ],
                        ),
                        Row(
                          spacing: 10.0,
                          children: [
                            state.initialState?.accountId ==
                                    AppConstants.currentAccountId
                                ? MimaButton(
                                    width: 120.0,
                                    variant: MimaButtonVariant.outlined,
                                    onPressed: () {},
                                    child: const Center(
                                      child: MimaText(text: 'Edit Profile'),
                                    ),
                                  )
                                : MimaButton(
                                    width: 120.0,
                                    variant: MimaButtonVariant.filled,
                                    onPressed: () {},
                                    child: const Center(
                                      child: MimaText(
                                        text: 'Follow',
                                        style: TextStyle(color: AppColor.white),
                                      ),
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
                  tabs: const <Tab>[
                    Tab(child: MimaText(text: 'Follower')),
                    Tab(child: MimaText(text: 'Following')),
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
            ],
          ),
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
