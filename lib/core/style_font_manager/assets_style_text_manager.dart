import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/font_manager/font_manager.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';

abstract class StyleTextManager {
  static TextStyle textStyle24w600(BuildContext context) => TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    color:
        Theme.of(context).textTheme.bodyLarge?.color ?? ColorManager.colorText,
  );

  static TextStyle textStyle18w400Gray(BuildContext context) => TextStyle(
    fontFamily: FontsManager.gretaArabic,
    // color: Theme.of(context).textTheme.bodyLarge?.color is Color
    //     ? Theme.of(context).textTheme.bodyLarge!.color
    //     : ColorManager.colorgrayText(context),
    fontSize: 18.sp,
    fontWeight: FontWeight.w400,
  );

  static TextStyle textStyle18w400Black(BuildContext context) => TextStyle(
    fontFamily: FontsManager.gretaArabic,
    // color: Theme.of(context).textTheme.bodyLarge?.color is Color
    //     ? Theme.of(context).textTheme.bodyLarge!.color
    //     : ColorManager.colorgrayText(context),
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
  );

  static TextStyle textStyle20w500Black1(BuildContext context) => TextStyle(
    // color:
    // Theme.of(context).brightness == Brightness.dark
    //     ? Colors.white
    //     : ColorManager.colorTextBlack1,
    // Theme.of(context).textTheme.bodyLarge?.color is Color
    // ? Theme.of(context).textTheme.bodyLarge!.color
    // : ColorManager.colorgrayText(context),
    fontSize: 20.sp,
    fontWeight: FontWeight.w500,
  );

  static TextStyle textStyle20w500Black1Bold(BuildContext context) => TextStyle(
    fontFamily: FontsManager.gretaArabic,
    // color:  Theme.of(context).textTheme.bodyLarge?.color is Color
    //                 ? Theme.of(context).textTheme.bodyLarge!.color
    //                 : ColorManager.colorgrayText(context),
    fontSize: 20.sp,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle textStyle16w400White = TextStyle(
    fontFamily: FontsManager.gretaArabic,
    color: ColorManager.colorWhite,
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
  );

  static TextStyle textStyle16w400Gray(BuildContext context) => TextStyle(
    // color: Theme.of(context).textTheme.bodyLarge?.color is Color
    //     ? Theme.of(context).textTheme.bodyLarge!.color
    //     : ColorManager.colorgrayText(context),
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    fontFamily: FontsManager.gretaArabic,
  );

  static TextStyle textStyle20w400Gray(BuildContext context) => TextStyle(
    // color: Theme.of(context).textTheme.bodyLarge?.color is Color
    //     ? Theme.of(context).textTheme.bodyLarge!.color
    //     : ColorManager.colorgrayText(context),
    fontFamily: FontsManager.gretaArabic,

    fontSize: 20.sp,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle textStyle22w400White = TextStyle(
    fontFamily: FontsManager.gretaArabic,
    color: ColorManager.colorWhite,
    fontSize: 22.sp,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle textStyle25w500White = TextStyle(
    fontFamily: FontsManager.gretaArabic,
    color: ColorManager.colorWhite,
    fontSize: 25.sp,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle textStyle14w300Black = TextStyle(
    color: ColorManager.colorTextBlack1,
    fontSize: 14.sp,
    fontWeight: FontWeight.w300,
  );

  static TextStyle textStyle30w400Black(BuildContext context) => TextStyle(
    fontFamily: FontsManager.gretaArabic,
    // color: Theme.of(context).brightness == Brightness.dark
    //     ? Colors.white
    //     : ColorManager.colorTextBlack1,
    fontSize: 30.sp,
    fontWeight: FontWeight.w400,
  );

  static TextStyle textStyle19w500(BuildContext context) => TextStyle(
    fontFamily: FontsManager.gretaArabic,
    color:
        Theme.of(context).textTheme.bodyLarge?.color ?? ColorManager.colorText,
    fontSize: 19.sp,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle textStyle18wBold = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 18.sp,
  );

  static TextStyle textStyle24w500(BuildContext context) => TextStyle(
    fontFamily: FontsManager.gretaArabic,
    fontSize: 24.sp,
    fontWeight: FontWeight.w500,
    // color: Theme.of(context).brightness == Brightness.dark
    //     ? Colors.white
    //     : ColorManager.colorTextBlack1,
  );
}
