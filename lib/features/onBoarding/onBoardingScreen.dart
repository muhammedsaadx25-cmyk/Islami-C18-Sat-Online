import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:quran_app/core/prefs_manager/prefs_manager.dart';
import 'package:quran_app/core/routes_manager.dart';
import 'package:quran_app/features/onBoarding/onBoardingModel.dart';
import 'package:quran_app/generated/assets.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _controller = PageController(initialPage: 0);
  late int currentPage;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    currentPage = 0;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(Assets.imagesIslamiImage),
              Expanded(
                child: PageView(
                  onPageChanged: (page) {
                    currentPage = page;
                    setState(() {});
                  },
                  controller: _controller,
                  children: OnBoardingModel.screens.map((e) {
                    return Column(
                      children: [
                        AspectRatio(
                          aspectRatio: 1,
                          child: Image.asset(
                            e.imageAsset,
                            height: 400,
                            fit: BoxFit.cover,
                          ),
                        ),
                        e.description.isEmpty
                            ? SizedBox(height: 80)
                            : SizedBox(),
                        Text(e.mainTitle, style: TextStyle(fontSize: 22)),
                        SizedBox(height: 40),
                        Text(
                          e.description,
                          style: TextStyle(fontSize: 18),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
              PagerController(
                currentPage: currentPage,
                totalPages: OnBoardingModel.screens.length,
                onBack: (){
                  if(currentPage > 0){
                    _controller.previousPage(duration: Duration(milliseconds: 500), curve: Curves.easeIn);
                  }
                },
                onNext: ()async {
                  if(currentPage ==  OnBoardingModel.screens.length -1){
                    await PrefsManager.saveFirstOpen();
                    Navigator.pushNamed(context, RoutesManager.homeScreen);
                  }else{
                    _controller.nextPage(duration: Duration(milliseconds: 500), curve: Curves.easeIn);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PagerController extends StatelessWidget {
  const PagerController({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onBack,
    required this.onNext
  });

  final int currentPage;
  final int totalPages;
  final void Function() onBack;
  final void Function() onNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Visibility(
          visible: currentPage != 0,
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          child: TextButton(
            onPressed: onBack,
            child: Text(
              "Back",
              style: TextStyle(fontSize: 14, color: Color(0xFFE2BE7F)),
            ),
          ),
        ),
        DotsIndicator(
          dotsCount: totalPages,
          position: currentPage.toDouble(),
          decorator: DotsDecorator(
            size: const Size.square(5.0),
            activeSize: const Size(15.0, 5.0),
            activeColor: Color(0xFFE2BE7F),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.0),
            ),
          ),
        ),
        TextButton(
          onPressed: onNext,
          child: Text(
            currentPage == totalPages - 1 ? "Finish" : "Next",
            style: TextStyle(fontSize: 14, color: Color(0xFFE2BE7F)),
          ),
        ),
      ],
    );
  }
}
