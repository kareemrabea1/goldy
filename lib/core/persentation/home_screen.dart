import 'package:flutter/material.dart';
import 'package:goldey/core/constants/app_colors.dart';
import 'package:goldey/core/constants/app_strings.dart';
import 'package:goldey/core/routing/app_router.dart';
import 'package:goldey/core/routing/routes.dart';
import 'package:goldey/features/gold/persention/view/gold_screen.dart';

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
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.goldScreen);
            },
            color: AppColors.goldColor,
          ),
          SizedBox(height: 10),
          CustomBotton(
            text: AppStrings.silver,
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.silverScreen);
            },
            color: AppColors.sliverColor,
          ),
        ],
      ),
    );
  }
}
