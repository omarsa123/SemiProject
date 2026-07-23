import 'package:semi_project/model/onboarding_page_model.dart';
import 'package:semi_project/resources/app_images.dart';

class Items {
  Items._();
  static  List<OnboardingPageModel> onboardingItems =[
    OnboardingPageModel(img: AppImgs.onboarding1 ,title:  "Explore the world easily" , desc: "To your desire"),
    OnboardingPageModel(img: AppImgs.onboarding2 ,title:  "Reach the unknown spot" , desc: "To your destination"),
    OnboardingPageModel(img: AppImgs.onboarding3 ,title:  "Make connects with explora" , desc: "To your dream trip")
  ];
}