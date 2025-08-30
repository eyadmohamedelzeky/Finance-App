import 'package:finance_app/core/extensions/sized_box.dart';
import 'package:finance_app/core/widgets/custom_app_bar.dart';
import 'package:finance_app/features/home/view/widgets/custom_card_visa.dart';
import 'package:flutter/material.dart';

class MyCard extends StatelessWidget {
  const MyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              12.ph,
              CustomAppBar(
                titleAppBar: 'All Cards',
                child: IconButton(
                  icon: Icon(Icons.more_horiz_sharp),
                  onPressed: () {},
                ),
              ),
              30.ph,
              ListView.separated(
                separatorBuilder: (context, index) => 15.ph,
                addAutomaticKeepAlives: true,
                cacheExtent: 250.5,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 2,
                itemBuilder: (context, index) => const CustomVisaCard(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
