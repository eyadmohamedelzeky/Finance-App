import 'dart:async';
import 'dart:developer';

import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/routes/app_routes.dart';
import 'package:finance_app/core/style/app_colors.dart';
import 'package:finance_app/core/widgets/custom_back_icon.dart';
import 'package:finance_app/core/widgets/primary_button.dart';
import 'package:finance_app/features/auth/view/widgets/otp_description.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpVerification extends StatefulWidget {
  const OtpVerification({super.key});

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  StreamController<ErrorAnimationType>? errorAnimationController;
  late TextEditingController controller;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              12.ph,
              const CustomBackIcon(),
              28.ph,
              const OtpDescription(),
              30.ph,
              Form(
                key: formKey,
                child: PinCodeTextField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if(value==null || value.isEmpty||value.length<4){
                      return 'Enter Your Code';
                    }
                      return null;
                  },
                  length: 4,
                  obscureText: false,
                  animationType: AnimationType.fade,
                  pinTheme: PinTheme(
                    inactiveFillColor: Color(0XFFE8ECF4),
                    inactiveColor: AppColors.greyColor.withValues(alpha: .1),
                    selectedFillColor: AppColors.whiteColor,
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(16.r),
                    fieldHeight: 60.h,
                    fieldWidth: 70.w,
                    activeFillColor: Colors.white,
                  ),
                  animationDuration: Duration(milliseconds: 300),
                  enableActiveFill: true,
                  errorAnimationController: errorAnimationController,
                  controller: controller,
                  onCompleted: (v) {
                    log("Completed");
                  },
                  onChanged: (value) {
                    log(value);
                    // setState(() {
                    //   currentText = value;
                    // });
                  },
                  beforeTextPaste: (text) {
                    log("Allowing to paste $text");
                    return true;
                  },
                  appContext: context,
                ),
              ),
              50.ph,
              PrimaryButton(
                onTap: () async {
                  if (formKey.currentState!.validate()) {
                  GoRouter.of(context).pushNamed(AppRoutes.homeScreen);

                  }
                },
                height: 56.h,
                width: 331.w,
                textColor: AppColors.whiteColor,
                borderRaduis: 8.r,
                buttonColor: AppColors.primaryColor,
                butonText: 'Verfiy',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
