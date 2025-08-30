import 'package:finance_app/core/style/app_styles.dart';
import 'package:flutter/material.dart';

class WelcomeBackWithName extends StatelessWidget {
  const WelcomeBackWithName({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome back', style: AppStyles.grey12MeduimStyle),
        Text('Eyad Mohamed', style: AppStyles.black16w500Style),
      ],
    );
  }
}
