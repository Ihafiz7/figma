import 'package:flutter/material.dart';
import 'package:figma_conversion/common_widgets/LocationScreen.dart';
import 'package:figma_conversion/common_widgets/OnboardingPage.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final int totalPages = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(onPressed: _goToLocation, child: const Text("Skip")),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              children: [
                Onboardingpage(
                  path: 'assets/videos/screen1.mp4',
                  title: 'Discover the world, one journey at a time.',
                  subtitle: 'From hidden gems to iconic destinations, we make travel simple, inspiring, and unforgettable. Start your next adventure today.',
                ),
                Onboardingpage(
                  path: 'assets/videos/screen2.mp4',
                  title: 'Explore new horizons, one step at a time.',
                  subtitle: 'Every trip holds a story waiting to be lived. Let us guide you to experiences that inspire, connect, and last a lifetime.',
                ),
                Onboardingpage(
                  path: 'assets/videos/screen3.mp4',
                  title: 'See the beauty, one journey at a time.',
                  subtitle: 'Travel made simple and exciting—discover places you’ll love and moments you’ll never forget.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: _onNextPress, child: const Text("Next")),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  void _goToLocation() {
    if (_currentPage == totalPages - 1) {
      _onNextPress();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onNextPress() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Locationscreen()),
    );
  }
}
