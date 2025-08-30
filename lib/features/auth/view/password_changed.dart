import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/routes/app_routes.dart';
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/style/app_styles.dart';
import 'package:finance_app/core/widgets/primary_button.dart';
import 'package:finance_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class PasswordChanged extends StatelessWidget {
  const PasswordChanged({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(Assets.images.svgs.done),
              20.ph,
              Text('Password Changed!', style: AppStyles.primaryHeadLinesStyle),
              40.ph,
              PrimaryButton(
                onTap: () {
                  GoRouter.of(context).pushReplacementNamed(AppRoutes.loginScreen);
                },
                height: 56.h,
                width: 331.w,
                textColor: AppColors.whiteColor,
                borderRaduis: 8.r,
                buttonColor: AppColors.primaryColor,
                butonText: 'Back to Login',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
