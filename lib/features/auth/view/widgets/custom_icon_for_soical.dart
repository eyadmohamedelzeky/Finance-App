import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomIconForSoical extends StatelessWidget {
  const CustomIconForSoical({super.key, required this.imagePath});
  final String imagePath;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.h,
      width: 105.w,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xffE8ECF4), width: 1.w),
      ),
      child: Center(
        child: SvgPicture.asset(imagePath, height: 24.h, width: 12.w),
      ),
    );
  }
}
