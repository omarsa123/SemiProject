import 'package:flutter/material.dart';
import 'package:semi_project/resources/app_dimn.dart';

import '../resources/app_colors.dart';
class AppFonts{
  AppFonts._();
  static final TextStyle bold24white = TextStyle(
      color: AppColors.pureWhite,
      fontSize: AppDim.lamdfont,
      fontWeight: FontWeight.w700
  );
  static final TextStyle bold36black = TextStyle(
      color: AppColors.pureBlack,
      fontSize: AppDim.extralafont,
      fontWeight: FontWeight.w700
  );
  static final TextStyle light24semiblack = TextStyle(
      color: AppColors.semiBlack,
      fontSize: AppDim.lamdfont,
      fontWeight: FontWeight.w300
  );
}
