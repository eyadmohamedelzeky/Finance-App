
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/style/app_styles.dart';
import 'package:finance_app/features/my_card/widgets/custom_contianer_with_new_icon.dart';
import 'package:finance_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.titleAppBar, this.child});
  final String titleAppBar;
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomContianerWithNewIcon(
          child: Center(
            child: Transform.translate(
              offset: const Offset(4, 0),
              child: IconButton(
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 20.w,
                  color: AppColors.blackColor,
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),
          ),
        ),
        Text(
          titleAppBar,
          style: AppStyles.black16w500Style.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
          ),
        ),
        CustomContianerWithNewIcon(
          child:
              child ??
              IconButton(
                icon: SvgPicture.asset(Assets.images.svgs.edit),
                color: AppColors.blackColor,
                onPressed: () {},
              ),
        ),
      ],
    );
  }
}
