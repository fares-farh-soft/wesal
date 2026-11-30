import 'package:flutter/material.dart';

class ColorManager {
  static const Color colorButton = Color(0xffB88822);
  static const Color colorText = Color(0xffB88822);
  static const Color colorgray = Color(0xff7C7B7B);
  static const Color colorgraySkip = Color(0xff848484);
  // static const Color colorgrayText = Color(0xff8E9091);
  static const Color colorgrayField = Color(0xffDEDEDE);
  static const Color colorAppBargray = Color(0xff67676780);
  static const Color colorDark = Color(0xff252525);
  static const Color colorDetails = Color(0xffFDF2DE);
  static const Color colorStarYellow = Colors.yellow;

  // static Color colorgrayText(BuildContext context) =>
  //   Theme.of(context).scaffoldBackgroundColor;

  static Color colorgrayText(BuildContext context) =>
      Theme.of(context).textTheme.bodyMedium?.color ??
      const Color.fromARGB(255, 238, 10, 10);

  static const Color backgroundColorWhite = Colors.white;
  static const Color backgroundColorWhiteAppBar = Colors.white;
  static const Color colorWhite = Colors.white;
  static const Color colorTextAppThemeWhite = Colors.white;

  static const Color colorTextBlack1 = Color(0xff333333);
  static const Color colorTextDarkk1 = Color(0xffFFFFFF);
  static const Color borderColorblack = Colors.black;
  

  static const Color colorBox = Color(0xff67676780);
}
