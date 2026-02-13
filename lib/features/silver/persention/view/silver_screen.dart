import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goldey/core/constants/app_image.dart';
import 'package:goldey/features/silver/persention/cubit/silver_cubit.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../gold/persention/widget/custom_text.dart';
import '../../data/repo/silver_repo.dart';
import '../cubit/silver_state.dart';

class SilverScreen extends StatelessWidget {
  const SilverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SilverCubit(SilverRepo())..getSilver(),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          iconTheme: IconThemeData(color: AppColors.goldColor),
          backgroundColor: Colors.black,
          title: Text(
            'Sliver',
            style: TextStyle(
              color: AppColors.goldColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: BlocBuilder<SilverCubit, SilverState>(
          builder: (context, state) {
            if (state is SilverLoadingState) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.sliverColor),
              );
            } else if (state is SilverErrorState) {
              return Center(
                child: Text(
                  state.errMsg,
                  style: const TextStyle(color: Colors.white),
                ),
              );
            } else if (state is SilverSuccessState) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(AppImage.silver, width: 200, height: 250),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(text: state.silverModel.price.toString()),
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
