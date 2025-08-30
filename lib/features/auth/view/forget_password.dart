import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/routes/app_routes.dart';
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/style/app_styles.dart';
import 'package:finance_app/core/widgets/custom_back_icon.dart';
import 'package:finance_app/core/widgets/custom_text_form_field.dart';
import 'package:finance_app/core/widgets/primary_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  late TextEditingController emailController;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                12.ph,
                const CustomBackIcon(),
                28.ph,
                SizedBox(
                  width: 280.w,
                  child: Text(
                    'Forgot Password?',
                    style: AppStyles.primaryHeadLinesStyle,
                  ),
                ),
                10.ph,
                Text(
                  "Don't worry! It occurs. Please enter the email address linked with your account.",
                  style: AppStyles.black16w500Style.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.greyColor,
                  ),
                ),
                32.ph,
                CustomTextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: emailController,
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        value.trim().isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                  hintText: 'Enter Your Email',
                ),
                30.ph,
                PrimaryButton(
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      
                    }
                  },
                  height: 56.h,
                  width: 331.w,
                  textColor: AppColors.whiteColor,
                  borderRaduis: 8.r,
                  buttonColor: AppColors.primaryColor,
                  butonText: 'Send Code',
                ),
                const Spacer(),
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: 'Remember Password? ',
                      style: AppStyles.black15BoldStyle.copyWith(
                        color: AppColors.primaryColor,
                      ),
                      children: [
                        TextSpan(
                          text: 'Login',
                          style: AppStyles.black15BoldStyle.copyWith(
                            color: AppColors.blackColor,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              GoRouter.of(
                                context,
                              ).pushNamed(AppRoutes.registerScreen);
                            },
                        ),
                      ],
                    ),
                  ),
                ),
                20.ph,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
