import 'package:flutter/material.dart';
import 'package:quran_app/core/assets_manager.dart';
import 'package:quran_app/core/colors_manager.dart';

class SebhaTab extends StatefulWidget {
  SebhaTab({super.key});
  static const String routeName = "Sebha tab";

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  int zekrIndex = 0;
  double rotationAngle = 0;

  List<String> azkar = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(ImageAssets.sebhaTabBgImage,
              fit: BoxFit.cover,
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: SingleChildScrollView(
              child: SafeArea(
                child: Column(
                  children: [
                    Image.asset(ImageAssets.islamiLogo, width: width * 0.8,),
                    SizedBox(height: height * 0.017),
                    Text(
                      'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 36, fontWeight: FontWeight.w700, color: ColorsManager.white,),
                    ),

                    SizedBox(height: height * 0.1),
                    GestureDetector(
                      onTap: onSebhaTap,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Transform.rotate(
                            angle: rotationAngle,
                            child: Image.asset(ImageAssets.sebhaImage, width: width * 0.8,),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(azkar[zekrIndex],
                                style: TextStyle(fontSize: 36, fontWeight: FontWeight.w700, color: ColorsManager.white,),
                              ),

                              SizedBox(height: height * 0.01),

                              Text("$counter",
                                style: TextStyle(fontSize: 36, color: ColorsManager.white,),
                              ),

                            ],
                          ),

                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void onSebhaTap() {
    setState(() {
      counter++;
      rotationAngle += 0.2;

      if (counter == 33) {
        counter = 0;
        zekrIndex++;

        if (zekrIndex == azkar.length) {
          zekrIndex = 0;
        }
      }
    });
  }
}



