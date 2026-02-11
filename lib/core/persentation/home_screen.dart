import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../widgets/custom__button.dart';

class HomeScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: .center,
        children: [
          CustomBotton(text: AppStrings.gold, onPressed: () {  }, color: AppColors.goldColor,),
          SizedBox(height: 15,),
          CustomBotton(text: AppStrings.silver, onPressed: () {  }, color: AppColors.silverColor,),

        ],
      ),
    );
  }

}