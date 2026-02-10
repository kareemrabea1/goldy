import 'package:flutter/material.dart';
import 'package:goldey/core/constants/app_colors.dart';
import 'package:goldey/core/constants/app_strings.dart';

import '../widgets/custom_botton.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomBotton(
            text: AppStrings.gold,
            onTap: () {},
            color: AppColors.goldColor,
          ),
          SizedBox(height: 10),
          CustomBotton(
            text: AppStrings.silver,
            onTap: () {},
            color: AppColors.sliverColor,
          ),
        ],
      ),
    );
  }
}
