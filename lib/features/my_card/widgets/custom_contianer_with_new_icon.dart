
import 'package:finance_app/core/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomContianerWithNewIcon extends StatelessWidget {
  const CustomContianerWithNewIcon({super.key, this.child});
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48.w,
      height: 48.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(width: 1.w, color: AppColors.greyColor),
      ),
      child: child,
    );
  }
}
