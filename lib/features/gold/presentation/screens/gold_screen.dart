import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interntasks/features/gold/data/models/gold_model.dart';
import 'package:interntasks/features/gold/data/repo/gold_repo.dart';
import 'package:interntasks/features/gold/presentation/cubit/gold_cubit.dart';
import 'package:interntasks/features/gold/presentation/cubit/gold_state.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/constants/app_strings.dart';
import 'widgets/custom_text.dart';

class GoldScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GoldCubit(GoldRepo())..getGold(),

      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text(
            AppStrings.title,
            style: TextStyle(
              fontSize: 30,
              fontWeight: .bold,
              color: AppColors.goldColor,
            ),
          ),
        ),
        body: BlocBuilder<GoldCubit, GoldState>(
          builder: (context, state) {
            if (state is GoldLadingState) {
              return Center(child: CircularProgressIndicator(color: Colors.white,));
            } else if (state is GoldErrorState) {
              return Text(state.e);
            }else if(state is GoldSuccessState){
              return Center(
                child: Column(
                  mainAxisAlignment: .center,
                  crossAxisAlignment: .center,
                  children: [
                    Image.asset(AppImages.goldImage, width: 300, height: 300),
                    Row(
                      mainAxisAlignment: .center,
                      children: [
                        customText(
                          t: state.goldModel.price.toString(),
                          c: AppColors.goldColor,
                        ),
                        SizedBox(width: 10,),
                        customText(t: AppStrings.price, c: AppColors.goldColor),
                      ],
                    ),
                  ],
                ),
              );
            }
            return Container();

          },
        ),
      ),
    );
  }
}
