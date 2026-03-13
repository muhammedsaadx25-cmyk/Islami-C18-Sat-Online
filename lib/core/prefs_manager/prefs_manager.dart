import 'package:quran_app/core/constant_manager.dart';
import 'package:quran_app/models/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {

  static Future<void> saveSura(SuraModel sura) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentSuras =
        prefs.getStringList(CacheConstant.mostRecentKey) ?? [];
    if(mostRecentSuras.contains(sura.suraIndex)){
      mostRecentSuras.remove(sura.suraIndex);
    }
    mostRecentSuras.add(sura.suraIndex);
    prefs.setStringList(CacheConstant.mostRecentKey, mostRecentSuras);
    print(mostRecentSuras.length);
  }

  static Future<List<SuraModel>> getMostRecentSuras() async {
    SharedPreferences prefs = await SharedPreferences.getInstance(); /// 1 min
    List<String> mostRecentSurasIndex =
        prefs.getStringList(CacheConstant.mostRecentKey) ?? [];
    List<SuraModel> mostRecentSuras = [];

    ///["1", "22", "50", "6"],
    for (int i = 0; i < mostRecentSurasIndex.length; i++) {
      int index = int.parse(mostRecentSurasIndex[i]);
      mostRecentSuras.add(SuraModel.suras[index-1]);
    }
    return mostRecentSuras.reversed.toList();
  }

  static Future<void> saveFirstOpen() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(CacheConstant.firstOpenedKey, false);
  }

  static Future<bool> isFirstOpened() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return  prefs.getBool(CacheConstant.firstOpenedKey) ?? true;
  }
}
