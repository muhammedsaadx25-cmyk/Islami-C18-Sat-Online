import 'package:flutter/cupertino.dart';
import 'package:quran_app/features/home/tabs/quran_tab/widgets/most_recently.dart';
import 'package:quran_app/models/sura_model.dart';

class SuraDetailsArguments{
  SuraModel sura;
  GlobalKey<MostRecentlyState>? mostRecentKey;
  SuraDetailsArguments({required this.sura,  this.mostRecentKey});
}