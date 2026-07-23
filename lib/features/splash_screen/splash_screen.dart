import 'dart:async';

import 'package:flutter/material.dart';
import 'package:semi_project/features/onboarding/onboarding_screen.dart';
import 'package:semi_project/resources/app_colors.dart';
import 'package:semi_project/resources/app_dimn.dart';
import 'package:semi_project/resources/app_fonts.dart';
import 'package:semi_project/resources/app_icons.dart';
import 'package:semi_project/resources/app_images.dart';
import 'package:flutter_svg/flutter_svg.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    init();
    super.initState();
  }
  void init (){
    Timer(Duration(seconds: 3), (){
      Navigator.push(context, MaterialPageRoute(builder: (context) => OnboardingScreen())
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.moodyBlue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppImgs.splashImg),
            Padding(padding: EdgeInsetsGeometry.only(top: AppDim.mediumpad)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Explora" , style: AppFonts.bold24white,),
                Padding(padding: EdgeInsetsGeometry.only(left: AppDim.mdsmpad)),
                SvgPicture.asset(AppIcons.logo),
              ],
            )
          ],
        ),
      ),
    );
  }

}
