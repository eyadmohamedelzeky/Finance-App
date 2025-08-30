
import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/style/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInfoForUser extends StatelessWidget {
  const CustomInfoForUser({
    super.key,
    required this.title,
    required this.subTitle,
  });
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          20.ph,
          Text(subTitle, style: AppStyles.black15BoldStyle),
          20.ph,
          const Divider(),
        ],
      ),
    );
  }
}
