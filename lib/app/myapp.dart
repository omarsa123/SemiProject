import 'package:flutter/material.dart';
import 'package:semi_project/features/splash_screen/splash_screen.dart';
import 'package:semi_project/resources/app_colors.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(scaffoldBackgroundColor: AppColors.backgroundcolor , fontFamily: 'Montserrat'),
      home: SplashScreen()
    );
  }
}
