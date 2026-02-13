import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interntasks/features/silver/data/models/silver_model.dart';
import 'package:interntasks/features/silver/data/repo/silver_repo.dart';
import 'package:interntasks/features/silver/presentation/cubit/silver_state.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../gold/presentation/screens/widgets/custom_text.dart';
import '../../data/models/silver_model.dart';
import '../cubit/silver_cubit.dart';

class SilverScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SilverCubit(SilverRepo())..getSilver(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation:20.0,
          backgroundColor: Colors.black,
          title: Text(
            AppStrings.title,
            style: TextStyle(color: Colors.white,fontSize: 30, fontWeight: .bold),
          ),
        ),
        body: BlocBuilder<SilverCubit, SilverState>(
          builder: (context, state) {
            if (state is SilverLoadingState) {
              return const Center(child: CircularProgressIndicator());
            }

            else if (state is SilverErrorState) {
              return Center(child: Text(state.message));
            }

            else if (state is SilverSuccessState) {
              return Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(AppImages.SilverImage, width: 200, height: 200),
                    const SizedBox(height: 60),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        customText(
                          t: state.silverModel.price.toString(),
                          c: AppColors.silverColor,
                        ),
                        const SizedBox(width: 10),
                        customText(t: AppStrings.price, c: AppColors.silverColor),
                      ],
                    ),
                  ],
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
