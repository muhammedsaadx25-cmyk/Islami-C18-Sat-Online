import 'package:flutter/material.dart';
import 'package:quran_app/core/assets_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:quran_app/core/colors_manager.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({Key? key}) : super(key: key);

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final controller = PageController();
  int currentPage = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: SafeArea(
        child: PageView(
          controller: controller,
          onPageChanged: (index) {
            setState(() {
              currentPage = index;
            });
          },
          children: [
            Container(
              color: ColorsManager.black,
              child: Align(
                alignment: Alignment.topCenter,
                child: SingleChildScrollView(
                  child:
                  Column(
                    children: [
                      Image.asset(ImageAssets.islamiLogo, width: width * 0.5,),
                      SizedBox(height: height * 0.08),
                      Image.asset(ImageAssets.firstIntro, width: width * 0.8,),
                      SizedBox(height: height * 0.08),
                      Text('Welcome to Islami App',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: ColorsManager.gold,),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Container(
              color: ColorsManager.black,
              child: Align(
                alignment: Alignment.topCenter,
                child: SingleChildScrollView(
                  child:
                  Column(
                    children: [
                      Image.asset(ImageAssets.islamiLogo, width: width * 0.5,),
                      SizedBox(height: height * 0.04),
                      Image.asset(ImageAssets.secondIntro, width: width * 0.8,),
                      SizedBox(height: height * 0.04),
                      Text('Welcome to Islami',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: ColorsManager.gold,),
                      ),
                      SizedBox(height: height * 0.04),
                      Text(
                        "We Are Very Excited To Have You In Our Community",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: ColorsManager.gold,),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Column(
              children: [
                Image.asset(ImageAssets.islamiLogo, width: width * 0.5,),
                SizedBox(height: height * 0.05),
                Image.asset(ImageAssets.thirdIntro, width: width * 0.8,),
                SizedBox(height: height * 0.05),
                Text('Reading the Quran',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: ColorsManager.gold),
                ),
                SizedBox(height: height * 0.05),
                Text('Read, and your Lord is the Most Generous',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: ColorsManager.gold,),
                ),
              ],
            ),

            Column(
              children: [
                Image.asset(ImageAssets.islamiLogo, width: width * 0.5,),
                SizedBox(height: height * 0.04),
                Image.asset(ImageAssets.fourthIntro, width: width * 0.8,),
                SizedBox(height: height * 0.04),
                Text('Bearish',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: ColorsManager.gold,),
                ),
                SizedBox(height: height * 0.04),
                Text('Praise the name of your Lord, the Most \n High',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: ColorsManager.gold,),
                ),
              ],
            ),

            Column(
              children: [
                Image.asset(ImageAssets.islamiLogo, width: width * 0.5,),
                SizedBox(height: height * 0.04),
                Image.asset(ImageAssets.fifthIntro, width: width * 0.8,),
                SizedBox(height: height * 0.04),
                Text('Holy Quran Radio',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: ColorsManager.gold,),
                ),
                SizedBox(height: height * 0.04),
                Text('You can listen to the Holy Quran Radio through the application for free and easily',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: ColorsManager.gold,),
                ),
              ],
            ),

          ],
        ),
      ),

      bottomSheet: Container(
        height: height * 0.1,
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        color: ColorsManager.black,
        child:
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            currentPage == 0
                ? SizedBox(width: width * 0.15)
                : TextButton(
              onPressed: () {
                controller.previousPage(
                  duration: Duration(milliseconds: 400),
                  curve: Curves.easeIn,
                );
              },
              child: Text(
                "Back",
                style: TextStyle(color: ColorsManager.gold, fontSize: 16, fontWeight: FontWeight.w700,),
              ),
            ),

            SmoothPageIndicator(
              controller: controller,
              count: 5,
              effect: ExpandingDotsEffect(
                dotColor: ColorsManager.grey,
                activeDotColor: ColorsManager.gold,
                dotHeight: height * 0.01,
                dotWidth: height * 0.01,
              ),
            ),

            TextButton(
              onPressed: () async {
                if (currentPage == 4){
                  final prefs = await SharedPreferences.getInstance();

                  await prefs.setBool("seenOnboarding", true);
                  Navigator.pushReplacementNamed(context, "/homeScreen");
                } else {
                  controller.nextPage(
                    duration: Duration(milliseconds: 400),
                    curve: Curves.easeIn,
                  );
                }
              },
              child: Text(
                currentPage == 4 ? "Finish" : "Next",
                style: TextStyle(color: ColorsManager.gold, fontSize: 16, fontWeight: FontWeight.w700,),
              ),
            ),
          ],
        ),
      ),
    );
  }
}