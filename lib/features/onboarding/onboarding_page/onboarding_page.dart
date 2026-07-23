import 'package:flutter/material.dart';
import 'package:semi_project/model/onboarding_page_model.dart';
import 'package:semi_project/resources/app_dimn.dart';
import 'package:semi_project/resources/app_fonts.dart';
import 'package:semi_project/resources/app_images.dart';
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key , required this.onboardingItem , required this.index});
  final OnboardingPageModel onboardingItem ;
  final int index;

  @override
  Widget build(BuildContext context) {
    double toppadding = index == 0 ? 91.0 : 91.0;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Center(
             child: SizedBox(child: Image.asset(onboardingItem.img) , height: 250,)
         ),
        Padding(
          padding:  EdgeInsets.only(top:toppadding , left: 20),
          child: Text(onboardingItem.title , style: AppFonts.bold36black),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: Text(onboardingItem.desc, style: AppFonts.light24semiblack,),
        )
    ],
    );
  }
}
