
import 'package:finance_app/core/style/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HelloRegister extends StatelessWidget {
  const HelloRegister({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280.w,
      child: Text(
        'Hello! Register to get started',
        style: AppStyles.primaryHeadLinesStyle,
      ),
    );
  }
}
