  import 'package:finance_app/core/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

BottomNavigationBarItem buildNavItem({
      required String asset,
      required String label,
      required int index,
      required int currentIndex
    }) {
      final isSelected = currentIndex == index;
      return BottomNavigationBarItem(
        icon: SvgPicture.asset(
          asset,
          colorFilter: ColorFilter.mode(
            isSelected ? AppColors.primaryColor : AppColors.greyColor,
            BlendMode.srcIn,
          ),
        ),
        label: label,
      );
    }