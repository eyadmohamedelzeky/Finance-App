import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/widgets/custom_back_icon.dart';
import 'package:finance_app/core/widgets/custom_text_form_field.dart';
import 'package:finance_app/core/widgets/primary_button.dart';
import 'package:finance_app/features/auth/view/widgets/custom_forget_password.dart';
import 'package:finance_app/features/auth/view/widgets/donnot_have_an_account.dart';
import 'package:finance_app/features/auth/view/widgets/login_with_soical_media.dart';
import 'package:finance_app/features/auth/view/widgets/login_or_register_with.dart';
import 'package:finance_app/features/auth/view/widgets/welcome_back.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isObscure = true;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  12.ph,
                  const CustomBackIcon(),
                  28.ph,
                  const WelcomBack(),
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
                  15.ph,
                  CustomTextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    obscureText: isObscure,
                    controller: passwordController,
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          value.trim().isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value.length < 8) {
                        return 'Password must be at least 8 characters long';
                      }

                      return null;
                    },
                    suffixIcon: Icon(Icons.visibility_off),
                    hintText: 'Enter Your password',
                  ),
                  15.ph,
                  const CustomForgetPassword(),
                  30.ph,
                  PrimaryButton(
                    onTap: () async {
                      if (formKey.currentState!.validate()) {}
                      // GoRouter.of(context).pushNamed(AppRoutes.homeScreen);
                    },
                    height: 56.h,
                    width: 331.w,
                    textColor: AppColors.whiteColor,
                    borderRaduis: 8.r,
                    buttonColor: AppColors.primaryColor,
                    butonText: 'login',
                  ),
                  35.ph,
                  const LoginOrRegisterWith(text: 'Login'),
                  22.ph,
                  const LoginWithSoicalMedia(),
                  150.ph,
                  const DonnotHaveAnAccount(),
                  20.ph,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
