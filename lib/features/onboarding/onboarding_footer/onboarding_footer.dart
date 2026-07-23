import 'package:flutter/material.dart';
import 'package:semi_project/resources/app_colors.dart';

class OnboardingFooter extends StatelessWidget {
  const OnboardingFooter({
    super.key,
    required this.currentPage,
    required this.onNext,
  });

  final int currentPage;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: List.generate(
              3,
                  (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.only(right: 6),
                width: currentPage == index ? 18 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: currentPage == index
                      ? AppColors.pureBlack
                      : AppColors.moodyBlue,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),

          InkWell(
            onTap: onNext,
            borderRadius: BorderRadius.circular(100),
            child: Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(
                color: AppColors.pureBlack,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
    );
  }
}