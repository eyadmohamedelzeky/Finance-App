import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/widgets/custom_app_bar.dart';
import 'package:finance_app/features/home/view/widgets/custom_info_for_user.dart';
import 'package:finance_app/features/home/view/widgets/my_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              15.ph,
              CustomAppBar(titleAppBar: 'My Profile'),
              30.ph,
              MyImage(height: 100.h, width: 100.w),
              20.ph,
              CustomInfoForUser(title: 'Full Name', subTitle: 'Eyad Mohamed'),
              20.ph,
              CustomInfoForUser(
                title: 'Email',
                subTitle: 'EyadMohamed@yahoo.com',
              ),
              CustomInfoForUser(
                title: 'Phone Number',
                subTitle: '+201010076119',
              ),
              CustomInfoForUser(title: 'Address', subTitle: 'Cairo'),
            ],
          ),
        ),
    );
  }
}
