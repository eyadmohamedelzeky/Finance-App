import 'package:finance_app/core/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CustomBackIcon extends StatelessWidget {
  const CustomBackIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        height: 41.h,
        width: 41.w,
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(color: const Color(0xffE8ECF4), width: 1.w),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Center(
          child: IconButton(
            onPressed: () {
              GoRouter.of(context).pop();
            },
            icon: Icon(
              Icons.arrow_back_ios_new,
              size: 20.sp,
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
