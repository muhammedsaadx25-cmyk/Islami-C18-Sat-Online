import 'package:flutter/material.dart';
import 'package:quran_app/generated/assets.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int sebhaCount = 0;
  List<String> thikrType = ["سبحان الله", "الحمد لله", "الله اكبر"];
  int currentThikrIndex = 0;
  double sebhaImageAngle = 0.2;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(Assets.imagesSebhaBackground)),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(Assets.imagesIslamiLogo),
              SizedBox(height: 16),
              Text(
                "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Column(
                children: [
                  Image.asset(Assets.imagesSebhaTipImage, height: 70,),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        sebhaImageAngle += 0.3;
                        if (sebhaCount + 1 > 33) {
                          sebhaCount = 0;
                          currentThikrIndex = (currentThikrIndex + 1) % 3;
                        } else {
                          sebhaCount += 1;
                        }
                      });
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Transform.rotate(
                          angle: sebhaImageAngle,
                          child: Image.asset(Assets.imagesSebhaImage, height: 300, fit: BoxFit.cover,),
                        ),
                        Column(
                          children: [
                            Text(
                              thikrType[currentThikrIndex],
                              style: TextStyle(
                                fontSize: 25,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              sebhaCount.toString(),
                              style: TextStyle(
                                fontSize: 25,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
