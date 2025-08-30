import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/widgets/custom_back_icon.dart';
import 'package:finance_app/core/widgets/custom_text_form_field.dart';
import 'package:finance_app/core/widgets/primary_button.dart';
import 'package:finance_app/features/auth/view/widgets/already_have_account.dart';
import 'package:finance_app/features/auth/view/widgets/hello_register.dart';
import 'package:finance_app/features/auth/view/widgets/login_with_soical_media.dart';
import 'package:finance_app/features/auth/view/widgets/login_or_register_with.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late TextEditingController usernameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isObscure = true;
  bool isObscureConfirm = true;
  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    usernameController = TextEditingController();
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
                  const HelloRegister(),
                  32.ph,
                  CustomTextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    controller: usernameController,
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          value.trim().isEmpty) {
                        return 'Please enter your name';
                      }

                      return null;
                    },
                    hintText: 'Username',
                  ),
                  15.ph,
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
                    hintText: 'Email',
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
                    suffixIcon: IconButton(
                      icon: Icon(
                        isObscure
                            ? Icons.visibility_off_outlined
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          isObscure = !isObscure;
                        });
                      },
                    ),
                    hintText: 'password',
                  ),
                  15.ph,
                  CustomTextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    obscureText: isObscureConfirm,
                    controller: confirmPasswordController,
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          value.trim().isEmpty) {
                        return 'Please enter your password';
                      }
                      if (passwordController.text !=
                          confirmPasswordController.text) {
                        return 'Passwords do not match';
                      }

                      return null;
                    },
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isObscureConfirm = !isObscureConfirm;
                        });
                      },
                      icon: Icon(
                        isObscureConfirm
                            ? Icons.visibility_off_outlined
                            : Icons.visibility,
                      ),
                    ),
                    hintText: 'Confirm password',
                  ),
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
                    butonText: 'Register',
                  ),
                  35.ph,
                  const LoginOrRegisterWith(text: 'Register'),
                  22.ph,
                  const LoginWithSoicalMedia(),
                  150.ph,
                  const AlreadyHaveAccount(),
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
