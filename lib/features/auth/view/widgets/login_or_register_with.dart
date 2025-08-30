
import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/style/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginOrRegisterWith extends StatelessWidget {
  const LoginOrRegisterWith({
    super.key,
    required this.text,
  });
final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: SizedBox(
            width: 100.w,
            child: Divider(color: AppColors.greyColor),
          ),
        ),
        12.pw,
        Text(
          'Or $text With',
          style: AppStyles.black15BoldStyle.copyWith(
            color: Color(0XFF6A707C),
          ),
        ),
        12.pw,
        Expanded(
          child: SizedBox(
            width: 100.w,
            child: Divider(color: AppColors.greyColor),
          ),
        ),
      ],
    );
  }
}
