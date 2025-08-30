import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/style/app_styles.dart';
import 'package:finance_app/features/home/functions/items_nav_bar.dart';
import 'package:finance_app/features/home/view/home_screen.dart';
import 'package:finance_app/features/my_card/view/my_card.dart';
import 'package:finance_app/features/profile/view/profile_screen.dart';
import 'package:finance_app/features/statistics/view/statistics_screen.dart';
import 'package:finance_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  List<Widget> screens = [
    const HomeScreen(),
    const StatisticsScreen(),
    const HomeScreen(),
    const MyCard(),
    const ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        unselectedItemColor: AppColors.greyColor,
        showUnselectedLabels: true,
        selectedIconTheme: IconThemeData(color: AppColors.primaryColor),
        selectedLabelStyle: AppStyles.black15BoldStyle.copyWith(
          fontWeight: FontWeight.w500,
          color: AppColors.blackColor,
        ),
        selectedItemColor: AppColors.blackColor,
        backgroundColor: AppColors.whiteColor,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        currentIndex: currentIndex,
        items: [
          buildNavItem(
            currentIndex: currentIndex,
            asset: Assets.images.svgs.home,
            label: 'Home',
            index: 0,
          ),
          buildNavItem(
            currentIndex: currentIndex,
            asset: Assets.images.svgs.stat,
            label: 'Statistic',
            index: 1,
          ),
          BottomNavigationBarItem(
            icon: Container(
              width: 48.sp,
              height: 48.sp,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryColor,
              ),
              child: Center(
                child: Container(
                  width: 24.sp,
                  height: 24.sp,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.add,
                    color: AppColors.primaryColor,
                    size: 20.sp,
                  ),
                ),
              ),
            ),
            label: '',
          ),
          buildNavItem(
            currentIndex: currentIndex,
            asset: Assets.images.svgs.wallet,
            label: 'My card',
            index: 3,
          ),
          buildNavItem(
            currentIndex: currentIndex,
            asset: Assets.images.svgs.profile,
            label: 'Profile',
            index: 4,
          ),
        ],
      ),
      body: SafeArea(child: screens[currentIndex]),
    );
  }
}
