import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:quran_app/core/assets_manager.dart';
import 'package:quran_app/core/extentions/context_ex.dart';

import 'widgets/hadith_item.dart';

class HadithTab extends StatelessWidget {
  const HadithTab({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(

        image: DecorationImage(
        fit: BoxFit.fill,
            image: AssetImage(ImageAssets.hadithTabBgImage))
      ),
      child: Column(
        children: [
          Image.asset(ImageAssets.islamiLogo),
        Expanded(
          child: CarouselSlider(
            options: CarouselOptions(
              height: double.infinity,
            viewportFraction: 0.8,
              enlargeCenterPage: true,
              enlargeFactor: 0.2,
      
            ),
            items: List.generate(50, (index)=> index+1).map((index)=> HadithItem(index: index,)).toList(),
          ),
        ),
        ],
      ),
    );
  }
}
