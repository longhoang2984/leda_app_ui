import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/features/discover/presentation/pages/discover_page.dart';
import 'package:leda_app/features/matches/presentation/pages/matches_page.dart';
import 'package:leda_app/features/profile/presentation/pages/profile_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

enum HomePageTab { profile, discover, matches }

extension HomePageTabExtension on HomePageTab {
  String get label {
    return switch (this) {
      HomePageTab.profile => LocaleKeys.profile.tr(),
      HomePageTab.discover => LocaleKeys.discover.tr(),
      HomePageTab.matches => LocaleKeys.matches.tr(),
    };
  }

  String get iconPath {
    return switch (this) {
      HomePageTab.profile => AppAssets.images.icProfile.path,
      HomePageTab.discover => AppAssets.images.icDiscover.path,
      HomePageTab.matches => AppAssets.images.icList.path,
    };
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  int currentIndex = 1;
  late final TabController _tabController;
  @override
  void initState() {
    super.initState();
    currentIndex = HomePageTab.values.indexOf(HomePageTab.profile);
    _tabController = TabController(
      length: HomePageTab.values.length,
      initialIndex: currentIndex,
      vsync: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: IndexedStack(
        index: currentIndex,
        children: [
          const ProfilePage(),
          const DiscoverPage(),
          const MatchesPage(),
        ],
      ),
      bottomNavigationBar: Container(
        height: 90,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: ColoredBox(
            color: AppColors.blackGray,
            child: TabBar(
              controller: _tabController,
              onTap: (int index) {
                setState(() {
                  currentIndex = index;
                });
              },
              indicator: BoxDecoration(
                color: currentIndex == _tabController.index
                    ? AppColors.white.withValues(alpha: 0.1)
                    : AppColors.blackGray,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              indicatorPadding: EdgeInsets.zero,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorWeight: 1,
              dividerColor: Colors.transparent,
              tabs: HomePageTab.values
                  .map(
                    (tab) => _tabItem(
                      tab,
                      isSelected: tab.index == _tabController.index,
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tabItem(HomePageTab tab, {bool isSelected = false}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          tab.iconPath,
          width: 20,
          height: 20,
          color: AppColors.white.withValues(
            alpha: tab.index == currentIndex ? 1 : 0.5,
          ),
        ),
        const SizedBox(height: 5),
        Center(
          child: Text(
            tab.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.white.withValues(
                alpha: tab.index == currentIndex ? 1 : 0.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
