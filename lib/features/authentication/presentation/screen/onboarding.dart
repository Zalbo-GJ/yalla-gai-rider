import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../core/routes/paths.dart' as path;
import '../../../../core/utils/colors.dart';
import '../../../../core/utils/images.dart';

class Onboarding extends StatefulWidget {
  Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> with TickerProviderStateMixin {
  List<OnboardingItem> onboardingItems = [
    OnboardingItem(
      backgroundImage: onboardingImageOne,
      text: 'Request Ride',
    ),
    OnboardingItem(
      backgroundImage: onboardingImageTwo,
      text: 'Real-time Tracking',
    ),
    OnboardingItem(
      backgroundImage: onboardingImageThree,
      text: 'Reliable Service',
      isLastPage: true,
    ),
  ];

  int currentIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.decelerate,
      ),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _changePage() {
    _animationController.reverse().then((_) {
      setState(() {
        if (currentIndex == onboardingItems.length - 1) {
          currentIndex = 0;
        } else {
          currentIndex++;
        }
      });
      _animationController.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _fadeAnimation,
              builder: (context, child) {
                return Container(
                  color: black,
                  child: Opacity(
                    opacity: _fadeAnimation.value,
                    child: Image.asset(
                      onboardingItems[currentIndex].backgroundImage,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 6.h, right: 6.w),
                child: Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    onTap: () {
                      context.go(path.login);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 5.w, vertical: 0.8.h),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: white.withOpacity(0.4),
                      ),
                      child: Text('Skip',
                          style: Theme.of(context).textTheme.labelSmall),
                    ),
                  ),
                ),
              ),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text(
                          maxLines: 2,
                          onboardingItems[currentIndex].text.split(' ')[0],
                          style: Theme.of(context).textTheme.displayLarge),
                      SizedBox(height: 1.h),
                      Text(
                          maxLines: 2,
                          onboardingItems[currentIndex].text.split(' ')[1],
                          style: Theme.of(context).textTheme.displayLarge),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      if (onboardingItems[currentIndex].isLastPage) {
                        context.go(path.login);
                      } else {
                        _changePage();
                      }
                    },
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: const BoxDecoration(
                        color: white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_forward,
                        color: black,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6.h),
            ],
          ),
        ],
      ),
    );
  }
}

class OnboardingItem {
  final String backgroundImage;
  final String text;
  final bool isLastPage;

  OnboardingItem({
    required this.backgroundImage,
    required this.text,
    this.isLastPage = false,
  });
}
