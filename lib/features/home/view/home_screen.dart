import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/features/home/view/widgets/custom_app_bar_header.dart';
import 'package:finance_app/features/home/view/widgets/custom_carousel_slider.dart';
import 'package:finance_app/features/home/view/widgets/custom_grid_view.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return  Column(
        children: [
          12.ph,
          const CustomAppBarHeader(),
          30.ph,
          const CustomCarouselSlider(),
          24.ph,
          const CustomGridView(),
        ],
    );
  }
}
