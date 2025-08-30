
import 'package:finance_app/core/routes/app_routes.dart';
import 'package:finance_app/core/style/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CustomForgetPassword extends StatelessWidget {
  const CustomForgetPassword({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {
          GoRouter.of(context).pushNamed(AppRoutes.forgetPassword);
        },
        child: Text(
          'Forgot Password?',
          style: AppStyles.black15BoldStyle.copyWith(
            color: Color(0XFF6A707C),
            fontSize: 14.sp,
          ),
        ),
      ),
    );
  }
}
