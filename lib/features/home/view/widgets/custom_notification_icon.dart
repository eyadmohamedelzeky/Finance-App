import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomNotificationIcon extends StatelessWidget {
  const CustomNotificationIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48.w,
      height: 48.h,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.greyColor.withValues(alpha: .2)),
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(
        Assets.images.svgs.notification,
        width: 17.w,
        height: 20.h,
        fit: BoxFit.scaleDown,
      ),
    );
  }
}
