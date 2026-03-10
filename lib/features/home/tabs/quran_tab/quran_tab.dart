import 'package:flutter/material.dart';
import 'package:quran_app/core/assets_manager.dart';
import 'package:quran_app/core/colors_manager.dart';
import 'package:quran_app/core/extentions/context_ex.dart';
import 'package:quran_app/core/prefs_manager/prefs_manager.dart';
import 'package:quran_app/models/sura_model.dart';

import 'widgets/most_recent_item.dart';
import 'widgets/most_recently.dart';
import 'widgets/sura_item.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SuraModel> filteredList = SuraModel.suras;
  GlobalKey<MostRecentlyState> mostRecentKey = GlobalKey<MostRecentlyState>();

  @override
  Widget build(BuildContext context) {
    List<int> arr = [];

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage(ImageAssets.quranTabBgImage))
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(ImageAssets.islamiLogo,),
              SizedBox(height: context.getHeight * 0.02),
              TextField(
                onChanged: (searchKey){
                 filterSurasListBySearchKey(searchKey);
                },
                style: TextStyle(color: ColorsManager.ofWhite, fontSize: 14),
                decoration: InputDecoration(
                  prefixIcon: ImageIcon(AssetImage(IconAssets.quran)),
                  labelText: "Sura name",
                ),
              ),
              SizedBox(height: context.getHeight * 0.02),

           MostRecently(key: mostRecentKey,),
              SizedBox(height: context.getHeight * 0.02),

              Text("suras List", style: Theme.of(context).textTheme.labelSmall),
              SizedBox(height: context.getHeight * 0.02),
              ListView.separated(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) =>
                    SuraItem(sura: filteredList[index], onClick: onClick,mostRecentKey: mostRecentKey,),

                separatorBuilder: (context, index) => Container(
                  margin: EdgeInsets.symmetric(horizontal: 40),
                  width: double.infinity,
                  height: 1,
                  color: Colors.white,
                ),
                itemCount: filteredList.length,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onClick(){
    setState(() {

    });
  }

  void filterSurasListBySearchKey(String searchKey) {
  filteredList = SuraModel.suras.where((sura)=>sura.suraNameEn.toUpperCase().contains(searchKey.toUpperCase())|| sura.suraNameAr.contains(searchKey)).toList();
  setState(() {

  });
  }
}
