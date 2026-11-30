import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core_widget/align/align.dart';
import 'package:wesal_app/core_widget/elevated_button/elevated_button_custom.dart';

class ButtonAlignCustom extends StatelessWidget {
  final Function? onPressed;
  final String? text;
  final double? bottomPadding;
  final double? TopPadding;
  final Color? borderColor;
  final Color? backgroundColor;
  final Color? textColor;

  final double? borderwidth;

  const ButtonAlignCustom({
    super.key,
    this.textColor,
    this.backgroundColor,
    required this.bottomPadding,
    required this.TopPadding,
    this.onPressed,
    this.text,
    this.borderColor,
    this.borderwidth,
  });

  @override
  Widget build(BuildContext context) {
    return XAlign(
      alignment: Alignment.bottomCenter,

      width: 0.1,
      height: 0.1,
      widget: Padding(
        padding: EdgeInsets.only(
          left: MediaQuery.of(context).size.width * 0.01.w,
          right: MediaQuery.of(context).size.width * 0.01.w,
          bottom: MediaQuery.of(context).size.height * bottomPadding!.h,
          top: MediaQuery.of(context).size.height * TopPadding!.h,
        ),
        child: SizedBox(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.060.h,
          child: XElevatedButton(
            backgroundColor: backgroundColor ?? ColorManager.colorButton,
            borderwidth: borderwidth ?? 0,
            borderColor: borderColor ?? ColorManager.colorButton,
            onPressed: () {
              onPressed!();
            },
            radius: 30,
            text: text ?? TextManager.next,

            textColor: textColor ?? ColorManager.colorWhite,

            fontSize: MediaQuery.of(context).size.width * 0.04.w,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
