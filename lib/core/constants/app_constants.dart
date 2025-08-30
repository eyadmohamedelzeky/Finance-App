  import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

List<Widget> images = [
    SvgPicture.asset(
      Assets.images.svgs.send,
      width: 24.w,
      fit: BoxFit.scaleDown,
      height: 24.h,
    ),

    SvgPicture.asset(
      colorFilter: ColorFilter.mode(AppColors.primaryColor, BlendMode.srcIn),

      Assets.images.svgs.wallet,
      width: 24.w,
      height: 24.h,
      fit: BoxFit.scaleDown,
    ),
    SvgPicture.asset(
      Assets.images.svgs.send,
      width: 24.w,
      height: 24.h,
      fit: BoxFit.scaleDown,
    ),
    SvgPicture.asset(
      Assets.images.svgs.users,
      width: 24.w,
      height: 24.h,
      fit: BoxFit.scaleDown,
    ),
  ];
  List<String> titles = ['Send money', 'Pay the bill', 'Request', 'Contact'];
  List<String> description = [
    'Take acc to acc',
    'Lorem ipsum',
    'Lorem ipsum',
    'Lorem ipsum',
  ];