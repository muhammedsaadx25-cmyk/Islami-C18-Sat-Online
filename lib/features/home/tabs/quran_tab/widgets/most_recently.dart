import 'package:flutter/material.dart';
import 'package:quran_app/core/extentions/context_ex.dart';
import 'package:quran_app/core/prefs_manager/prefs_manager.dart';
import 'package:quran_app/core/routes_manager.dart';
import 'package:quran_app/models/sura_details_args.dart';
import 'package:quran_app/models/sura_model.dart';

import 'most_recent_item.dart';

class MostRecently extends StatefulWidget {

   MostRecently({super.key, });

  @override
  State<MostRecently> createState() => MostRecentlyState();
}

class MostRecentlyState extends State<MostRecently> {
   List<SuraModel> mostRecentSuras = [];

   void loadMostRecent()async{
     mostRecentSuras = await PrefsManager.getMostRecentSuras();
     setState(() {

     });
   }
   @override
  void initState() {
     print("ana da5alt el init");
    super.initState();
    loadMostRecent();

  }

  // @override
  // void didUpdateWidget(covariant MostRecently oldWidget) {
  //   // TODO: implement didUpdateWidget
  //   super.didUpdateWidget(oldWidget);
  //   loadMostRecent();
  // }

  @override
  Widget build(BuildContext context) {

    return  Visibility(
      visible: mostRecentSuras.isEmpty ? false : true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Most Recently",
            style: Theme.of(context).textTheme.labelSmall,
          ),
          SizedBox(height: context.getHeight * 0.02),

          SizedBox(
            height: context.getHeight * 0.17,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => InkWell(
                  onTap: (){
                    PrefsManager.saveSura(mostRecentSuras[index]);
                    Navigator.pushNamed(context, RoutesManager.suraDetailsScreen,arguments: SuraDetailsArguments(sura: mostRecentSuras[index],mostRecentKey: widget.key as GlobalKey<MostRecentlyState> ));

                  },
                  child: MostRecentItem(sura: mostRecentSuras[index],)),
              separatorBuilder: (context, index) => SizedBox(width: 5),
              itemCount: mostRecentSuras.length,
            ),
          ),
        ],
      ),
    );
  }
}
