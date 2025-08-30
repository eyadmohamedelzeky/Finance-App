
import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/style/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomItemGridView extends StatelessWidget {
  const CustomItemGridView({
    super.key,
    required this.images,
    required this.titles,
    required this.description,
    required this.index,
  });

  final List<Widget> images;
  final List<String> titles;
  final List<String> description;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffE3E9ED), width: 1.w),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              color: AppColors.secondaryColor.withValues(alpha: .1),
            ),
            child: images[index],
          ),
          15.ph,
          Text(
            titles[index],
            style: AppStyles.black16w500Style.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            description[index],
            style: AppStyles.grey12MeduimStyle.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
