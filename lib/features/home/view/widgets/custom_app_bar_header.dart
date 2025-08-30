
import 'package:finance_app/features/home/view/widgets/custom_notification_icon.dart';
import 'package:finance_app/features/home/view/widgets/my_image.dart';
import 'package:finance_app/features/home/view/widgets/welcome_back_with_name.dart';
import 'package:flutter/material.dart';

class CustomAppBarHeader extends StatelessWidget {
  const CustomAppBarHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const MyImage(),
        const WelcomeBackWithName(),
        const Spacer(),
        const CustomNotificationIcon(),
      ],
    );
  }
}
