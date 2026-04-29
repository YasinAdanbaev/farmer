import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/app_assets/app_icons.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/routes/app_router.gr.dart';
import 'package:farmer/core/theme/app_colors.dart';
import 'package:farmer/feauteres/widgets/app_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  final storage = Storage();
  bool isLiveStock = true;

  @override
  void initState() {
    isLiveStock = storage.isLiveStock ?? true;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: [
        isLiveStock ? LiveStockHome() : CropHome(),
        isLiveStock ? LiveStockStatistic() : CropStatistic(),
        Calculator(),
        isLiveStock ? LiveStockRecommend() : CropRecommend(),
        isLiveStock ? LiveStockProfile() : CropProfile(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);

        Widget buildNavItem(String icon, int index, TabsRouter router) {
          final isActive = router.activeIndex == index;

          return IconButton(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 0),
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            color: Colors.transparent,
            focusColor: Colors.transparent,
            onPressed: () => router.setActiveIndex(index),
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 32,
                  child: SvgPicture.asset(
                    icon,
                    colorFilter: isActive
                        ? const ColorFilter.mode(
                            AppColors.mainGreen,
                            BlendMode.srcIn,
                          )
                        : null,
                  ),
                ),
              ],
            ),
          );
        }

        return AppScaffold(
          hasAppBar: false,
          bottomNavigationBar: BottomAppBar(
            height: 50.h,
            color: Colors.white,
            notchMargin: 0.0,
            elevation: 5,
            padding: EdgeInsets.zero,
            shadowColor: Colors.black26,
            child: SizedBox(
              height: 34.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  buildNavItem(AppIcons.navbarHome, 0, tabsRouter),
                  buildNavItem(AppIcons.navbarStatic, 1, tabsRouter),
                  buildNavItem(AppIcons.navbarCalculator, 2, tabsRouter),
                  buildNavItem(AppIcons.navbarRecommend, 3, tabsRouter),
                  buildNavItem(AppIcons.navbarProfile, 4, tabsRouter),
                ],
              ),
            ),
          ),
          body: child,
        );
      },
    );
  }
}
