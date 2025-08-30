
import 'package:finance_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyImage extends StatelessWidget {
  const MyImage({
    super.key, this.width, this.height, this.fit,
  });
final double? width;
final double? height;
final BoxFit? fit;
  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Assets.images.png.onBoarding.image(
        width:width?? 48.w,
        height:height?? 48.h,
        fit:fit
      ),
    );
  }
}
