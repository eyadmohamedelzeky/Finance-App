import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/widgets/custom_back_icon.dart';
import 'package:finance_app/core/widgets/custom_text_form_field.dart';
import 'package:finance_app/core/widgets/primary_button.dart';
import 'package:finance_app/features/auth/view/widgets/create_new_password_description.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewPassword extends StatefulWidget {
  const NewPassword({super.key});

  @override
  State<NewPassword> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPassword> {
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  bool isObscure = true;
  bool isObscureConfirm = true;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.w),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  12.ph,
                  const CustomBackIcon(),
                  28.ph,
                 const CreateNewPasswordDescription(),
                  32.ph,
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
                    hintText: 'New Password',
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
                    },
                    height: 56.h,
                    width: 331.w,
                    textColor: AppColors.whiteColor,
                    borderRaduis: 8.r,
                    buttonColor: AppColors.primaryColor,
                    butonText: 'Reset Password',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
