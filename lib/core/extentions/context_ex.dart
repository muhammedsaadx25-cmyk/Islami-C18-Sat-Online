import 'package:flutter/cupertino.dart';

extension ContextExtension on BuildContext{
   get getWidth{
   return MediaQuery.sizeOf(this).width;
  }
 get getHeight{
    return MediaQuery.sizeOf(this).height;
  }
}