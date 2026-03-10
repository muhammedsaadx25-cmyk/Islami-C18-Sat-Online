import 'package:flutter/material.dart';
import 'package:quran_app/core/assets_manager.dart';
import 'package:quran_app/core/colors_manager.dart';
import 'package:quran_app/models/sura_model.dart';

class MostRecentItem extends StatelessWidget {
   MostRecentItem({super.key, required this.sura});
SuraModel sura;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: ColorsManager.gold
      ),


      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(sura.suraNameEn, style: Theme.of(context).textTheme.titleLarge,),
              Text(sura.suraNameAr, style: Theme.of(context).textTheme.titleLarge,),
              Text("${sura.versesNum} Verses ", style: Theme.of(context).textTheme.titleSmall,),
            ],
          ),
          Image.asset(ImageAssets.mostRecentCardImage)
        ],
      ),
    );
  }
}
