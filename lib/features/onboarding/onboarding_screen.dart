import 'package:flutter/material.dart';
import 'package:semi_project/features/home_screen/home.dart';
import 'package:semi_project/features/onboarding/onboarding_footer/onboarding_footer.dart';
import 'package:semi_project/features/onboarding/onboarding_page/onboarding_page.dart';
import 'package:semi_project/uiconstants/onboarding_items.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();

  int pageIndex = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void nextPage() {
    if (pageIndex < Items.onboardingItems.length - 1) {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: Items.onboardingItems.length,
                onPageChanged: (index) {
                  setState(() {
                    pageIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingPage(
                    onboardingItem: Items.onboardingItems[index],
                    index: index,
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                bottom: 30,
              ),
              child: OnboardingFooter(
                currentPage: pageIndex,
                onNext: nextPage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}