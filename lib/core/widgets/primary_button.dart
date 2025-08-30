import 'package:finance_app/core/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    this.butonText,
    this.onTap,
    this.textColor,
    this.buttonColor,
    this.width,
    this.height,
    this.borderRaduis,
    this.fontSize,
    this.borderColor,
  });
  final String? butonText;
  final void Function()? onTap;
  final Color? textColor;
  final Color? buttonColor;
  final double? width;
  final double? height;
  final double? borderRaduis;
  final double? fontSize;
  final Color? borderColor;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(
          buttonColor ?? AppColors.primaryColor,
        ),
        foregroundColor: WidgetStateProperty.all(
          textColor ?? AppColors.whiteColor,
        ),
        fixedSize: WidgetStateProperty.all(
          Size(width ?? 331.w, height ?? 56.h),
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRaduis ?? 8.r),
            side: BorderSide(
              color: borderColor ?? AppColors.primaryColor,
              width: 1.w,
            ),
          ),
        ),
      ),
      onPressed: onTap,
      child: Text(
        butonText ?? '',
        style: TextStyle(fontSize: fontSize ?? 16.sp),
      ),
    );
  }
}
