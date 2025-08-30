
import 'package:finance_app/features/auth/view/widgets/custom_icon_soical_media.dart';
import 'package:finance_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class LoginWithSoicalMedia extends StatelessWidget {
  const LoginWithSoicalMedia({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomIconSoicalMedia(
          imagePath: Assets.images.svgs.facebook,
          onTap: () {},
        ),
        CustomIconSoicalMedia(
          imagePath: Assets.images.svgs.google,
          onTap: () {},
        ),
        CustomIconSoicalMedia(
          imagePath: Assets.images.svgs.apple,
          onTap: () {},
        ),
      ],
    );
  }
}
