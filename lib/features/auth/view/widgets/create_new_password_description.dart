import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/style/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreateNewPasswordDescription extends StatelessWidget {
  const CreateNewPasswordDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 280.w,
          child: Text(
            'Create new password',
            style: AppStyles.primaryHeadLinesStyle,
          ),
        ),
        10.ph,
        Text(
          "Your new password must be unique from those previously used.",
          style: AppStyles.black16w500Style.copyWith(
            fontSize: 14.sp,
            color: AppColors.greyColor,
          ),
        ),
      ],
    );
  }
}
