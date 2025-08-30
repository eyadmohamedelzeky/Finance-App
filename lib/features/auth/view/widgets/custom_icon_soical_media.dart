import 'package:finance_app/features/auth/view/widgets/custom_icon_for_soical.dart';
import 'package:flutter/material.dart';

class CustomIconSoicalMedia extends StatelessWidget {
  const CustomIconSoicalMedia({super.key, this.onTap, required this.imagePath});
  final Function()? onTap;
  final String imagePath;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: CustomIconForSoical(imagePath: imagePath),
    );
  }
}
