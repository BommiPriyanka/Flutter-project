import 'package:flutter/material.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  bool isLastPage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(16),
        child: PageView(
          controller: _controller,
          onPageChanged: (index) {
            setState(() {
              isLastPage = (index == 2); // last page index
            });
          },
          children: [
            buildPage(
              color: Colors.deepPurple.shade50,
              image: 'images/onboarding1.png',
              title: 'Welcome to Starlight',
              subtitle: 'Discover delicious food items at your fingertips!',
            ),
            buildPage(
              color: Colors.deepPurple.shade100,
              image: 'images/onboarding2.png',
              title: 'Easy Shopping',
              subtitle: 'Add products to your cart with a single tap.',
            ),
            buildPage(
              color: Colors.deepPurple.shade200,
              image: 'images/onboarding3.png',
              title: 'Fast Checkout',
              subtitle: 'Secure payments and quick delivery to your doorstep.',
            ),
          ],
        ),
      ),
      bottomSheet: isLastPage
          ? SizedBox(
        height: 80,
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            shape: const RoundedRectangleBorder(),
          ),
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/login');
          },
          child: const Text(
            "Get Started",
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
        ),
      )
          : Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 80,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () => _controller.jumpToPage(2),
              child: const Text("Skip"),
            ),
            Center(
              child: SmoothPageIndicator(
                controller: _controller,
                count: 3,
                effect: const WormEffect(
                  activeDotColor: Colors.deepPurple,
                  dotHeight: 10,
                  dotWidth: 10,
                ),
              ),
            ),
            TextButton(
              onPressed: () => _controller.nextPage(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              ),
              child: const Text("Next"),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPage({
    required Color color,
    required String image,
    required String title,
    required String subtitle,
  }) {
    return Container(
      color: color,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 250),
          const SizedBox(height: 40),
          Text(
            title,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
