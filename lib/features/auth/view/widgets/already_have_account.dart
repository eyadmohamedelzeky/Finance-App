
import 'package:finance_app/core/routes/app_routes.dart';
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/style/app_styles.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AlreadyHaveAccount extends StatelessWidget {
  const AlreadyHaveAccount({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        text: TextSpan(
          text: 'Already have an account? ',
          style: AppStyles.black15BoldStyle.copyWith(
            color: AppColors.primaryColor,
          ),
          children: [
            TextSpan(
              text: 'Login Now',
              style: AppStyles.black15BoldStyle.copyWith(
                color: AppColors.blackColor,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  GoRouter.of(
                    context,
                  ).pushNamed(AppRoutes.loginScreen);
                },
            ),
          ],
        ),
      ),
    );
  }
}
