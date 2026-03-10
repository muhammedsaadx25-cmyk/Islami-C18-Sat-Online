import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quran_app/core/assets_manager.dart';
import 'package:quran_app/core/colors_manager.dart';
import 'package:quran_app/features/sura_details/widgets/verse_item.dart';
import 'package:quran_app/models/sura_details_args.dart';
import 'package:quran_app/models/sura_model.dart';

class SuraDetailsScreen extends StatefulWidget {
  SuraDetailsScreen({super.key,});


  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses = [];
  late SuraDetailsArguments arguments;

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    arguments = ModalRoute
        .of(context)!
        .settings
        .arguments as SuraDetailsArguments;

    _loadSuraContent(arguments.sura.suraIndex);
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    /// lazem ykon m3aya ref 3la state bta3t el most recent leeh ?
    /// 3lshan a2dar a3ml access ll function bta3t loadMostRecent
   arguments.mostRecentKey?.currentState?.loadMostRecent();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(arguments.sura.suraNameEn)),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(ImageAssets.suraDetailsPatternLeft),
                Text(
                  arguments.sura.suraNameAr,
                  style: Theme
                      .of(context)
                      .textTheme
                      .bodyLarge,
                ),
                Image.asset(ImageAssets.suraDetailsPatternRight),
              ],
            ),
            Expanded(
                child: verses.isEmpty
                    ? Center(
                  child: CircularProgressIndicator(color: ColorsManager.gold),
                ):
                ListView.builder(
                  itemBuilder: (context, index) =>VerseItem(verse: verses[index]),
                  itemCount: verses.length,)
            ),
          ],
        ),
      ),
    );
  }

  void _loadSuraContent(String index)  {
    String filePath = "assets/files/suras/$index.txt";

    String fileContent;
    rootBundle.loadString(filePath).then((fileContent){
      List<String> suraLines = fileContent.trim().split('\n');

      for (int i = 0; i < suraLines.length; i++) {
        suraLines[i] += "(${i + 1})";
      }
      setState(() {
        verses = suraLines;
      });
    });





  }
}
