
import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/style/app_styles.dart';
import 'package:finance_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomVisaCard extends StatelessWidget {
  const CustomVisaCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 327.w,
      height: 179.h,
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            child: Assets.images.png.layer1.image(
              width: 153.w,
              height: 153.h,
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            child: Assets.images.png.layer2.image(
              width: 277.w,
              height: 277.h,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10.0.sp),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'X-Card',
                      style: AppStyles.grey12MeduimStyle.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.sp,
                        color: AppColors.whiteColor,
                      ),
                    ),
                    SvgPicture.asset(
                      Assets.images.svgs.visa,
                      colorFilter: ColorFilter.mode(
                        AppColors.whiteColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
               Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text('Balance', style: AppStyles.grey12MeduimStyle.copyWith(
                    fontSize: 14.sp,
                    color: Color(0XFFFDFDFD)
                   )),
                8.ph,
                Text(
                  '23400 EG',
                  style: AppStyles.black16w500Style.copyWith(
                    color: AppColors.whiteColor,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '****  3434',
                      style: AppStyles.black16w500Style.copyWith(
                        color: AppColors.whiteColor,
                      ),
                    ),
                     Text(
                      '12/24',
                      style: AppStyles.black16w500Style.copyWith(
                        color: AppColors.whiteColor,
                      ),
                    ),
                  ],
                ),
                ],
               )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
