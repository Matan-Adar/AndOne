import 'package:and_one/components/on_board_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:and_one/pages/countries_page.dart';

class OnboardingPage extends StatefulWidget {
  @override
  _OnboardingPageState createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  bool isLastPage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() => isLastPage = (index == 2));
            },
            children: [
              OnBoardContainer(
                title: "Track Your Favorite Teams!",
                description:
                    "Stay updated with live scores, game highlights, and team stats.",
                image: "assets/images/OnBoardingImg1.png",
              ),
              OnBoardContainer(
                title: "Choose Your Favorite Teams!",
                description:
                    "Follow teams you love and get game updates instantly.",
                image: "assets/images/OnBoardingImg2.png",
              ),
              OnBoardContainer(
                title: "Watch Highlights & Analyze Stats!",
                description:
                    "Get match insights, player stats, and video highlights from every game.",
                image: "assets/images/OnBoardingImg3.png",
              ),
            ],
          ),

          // Skip Button
          Positioned(
            top: 40,
            right: 20,
            child: isLastPage
                ? SizedBox()
                : TextButton(
                    onPressed: () => Get.offAll(() => CountriesPage()),
                    child: Text("Skip", style: TextStyle(color: Colors.white)),
                  ),
          ),

          // Smooth Page Indicator & Next Button
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SmoothPageIndicator(
                  controller: _controller,
                  count: 3,
                  effect: ExpandingDotsEffect(
                    activeDotColor: Colors.orange,
                    dotHeight: 8,
                    dotWidth: 8,
                  ),
                ),
                SizedBox(height: 20),
                isLastPage
                    ? ElevatedButton(
                        onPressed: () => Get.offAll(() => CountriesPage()),
                        child: Text("Get Started"),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                              horizontal: 50, vertical: 15),
                        ),
                      )
                    : ElevatedButton(
                        onPressed: () {
                          _controller.nextPage(
                            duration: Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: Text("Next"),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
