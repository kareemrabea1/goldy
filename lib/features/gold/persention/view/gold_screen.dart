import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goldey/core/constants/app_image.dart';
import 'package:goldey/features/gold/data/repo/gold_repo.dart';
import 'package:goldey/features/gold/persention/cubit/gold_cubit.dart';
import 'package:goldey/features/gold/persention/cubit/gold_state.dart';

import '../../../../core/constants/app_colors.dart';
import '../widget/custom_text.dart';

class GoldScreen extends StatelessWidget {
  const GoldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GoldCubit(GoldRepo())..getGold(),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          iconTheme: IconThemeData(color: AppColors.goldColor),
          backgroundColor: Colors.black,
          title: Text(
            'Gold',
            style: TextStyle(
              color: AppColors.goldColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: BlocBuilder<GoldCubit, GoldState>(
          builder: (context, state) {
            if (state is GoldLoadingState) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.goldColor),
              );
            } else if (state is GoldErrorState) {
              return Center(
                child: Text(
                  state.errMsg,
                  style: const TextStyle(color: Colors.white),
                ),
              );
            } else if (state is GoldSuccessState) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(AppImage.gold, width: 200, height: 250),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(text: state.goldModel.price.toString()),
                      const SizedBox(width: 5),
                      const CustomText(text: 'EGP'),
                    ],
                  ),
                ],
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
