import 'package:flutter/material.dart';
import 'package:quran_app/core/colors_manager.dart';

class VerseItem extends StatelessWidget {
  const VerseItem({super.key, required this.verse});
  final String verse;

  @override
  Widget build(BuildContext context) {
    return  Card(
        color: ColorsManager.black.withOpacity(0.4),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(verse, style: Theme.of(context).textTheme.bodyMedium, textDirection: TextDirection.rtl,textAlign: TextAlign.center,),
        ));
  }
}
