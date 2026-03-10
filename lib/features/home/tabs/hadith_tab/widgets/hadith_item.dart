import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quran_app/core/assets_manager.dart';
import 'package:quran_app/core/colors_manager.dart';
import 'package:quran_app/models/hadith_model.dart';

class HadithItem extends StatefulWidget {
   HadithItem({super.key, required this.index});
  int index;

  @override
  State<HadithItem> createState() => _HadithItemState();
}

class _HadithItemState extends State<HadithItem> {
HadithModel? hadith;
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadHadithContent(widget.index);
  }
  @override
  Widget build(BuildContext context) {

    return Container(

      padding: EdgeInsets.only(left: 8, right: 8, top: 12),
      margin: EdgeInsets.symmetric(vertical: 20, horizontal: 8),

      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageAssets.hadithCardBgImage)),
        color: ColorsManager.gold,
        borderRadius: BorderRadius.circular(16)
      ),
      child: hadith == null ? Center(child: CircularProgressIndicator(),): 
      Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(ImageAssets.suraDetailsPatternLeft, color: Colors.black,),
                      Image.asset(ImageAssets.suraDetailsPatternRight, color: Colors.black,),
                    ],
                  ),
                  Text(hadith!.title, textAlign: TextAlign.center,style: TextStyle(color: ColorsManager.black),),
                  Text(hadith!.content, textAlign: TextAlign.center, textDirection: TextDirection.rtl,style: TextStyle(color: ColorsManager.black),),

                ],
              ),
            ),
          ),
          Image.asset(ImageAssets.hadithCardBottomImage)
        ],
      ),
    );
  }

  void _loadHadithContent(int index)async{
    String filePath = "assets/files/ahadith/h$index.txt";
    String fileContent =await  rootBundle.loadString(filePath);
    List<String> hadithLines = fileContent.split('\n');
    String title = hadithLines[0];
    hadithLines.removeAt(0);
   String content =  hadithLines.join();
   setState(() {
     hadith = HadithModel(title: title, content: content);

   });

  }
}
