import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/routes/app_routes.dart';
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/style/app_styles.dart';
import 'package:finance_app/core/widgets/primary_button.dart';
import 'package:finance_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.images.png.onBoarding.image(
              fit: BoxFit.fill,
              width: double.infinity,
              height: 600.h,
            ),
            20.ph,
            PrimaryButton(
              onTap: () {
                GoRouter.of(context).pushNamed(AppRoutes.loginScreen);
              },
              height: 56.h,
              width: 331.w,
              textColor: AppColors.whiteColor,
              borderRaduis: 8.r,
              buttonColor: AppColors.primaryColor,
              butonText: 'login',
            ),
            10.ph,
            PrimaryButton(
              onTap: () {
                GoRouter.of(context).pushNamed(AppRoutes.registerScreen);
              },
              width: 331.w,
              height: 56.h,
              textColor: AppColors.primaryColor,
              borderRaduis: 8.r,
              buttonColor: AppColors.whiteColor,
              butonText: 'Register',
            ),
            46.ph,
            Text(
              'Continue as Guest',
              style: AppStyles.black15BoldStyle.copyWith(
                color: Color(0xff202955),
              ),
            ),
            20.ph,
          ],
        ),
      ),
    );
  }
}
