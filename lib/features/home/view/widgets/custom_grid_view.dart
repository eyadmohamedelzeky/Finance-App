
import 'package:finance_app/core/constants/app_constants.dart';
import 'package:finance_app/features/home/view/widgets/custom_item_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomGridView extends StatelessWidget {
  const CustomGridView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        itemCount: 4,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8.sp,
          crossAxisSpacing: 16.sp,
        ),
        itemBuilder: (context, index) => CustomItemGridView(
          index: index,
          images: images,
          titles: titles,
          description: description,
        ),
      ),
    );
  }
}
