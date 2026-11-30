import 'package:flutter/material.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';

class XTextButton extends StatelessWidget {
  double? fontSize;
  double? vertical;
  double? horizontal;
  String? text;
  Function? onPressed;
  Widget? widget;
  XTextButton({
    super.key,
    required this.widget,
    this.text,
    this.fontSize,
    this.vertical,
    this.horizontal,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: vertical ?? 0,
        horizontal: horizontal ?? 0,
      ),
      child: TextButton(
      
        // style:
        // ButtonStyle(
        //   overlayColor: MaterialStateProperty.all( Color.fromARGB(0, 6, 26, 160)),
        //   backgroundColor: MaterialStateProperty.all( Color.fromARGB(0, 165, 25, 25)),
        //   foregroundColor: MaterialStateProperty.all(Colors.black),
        //   shadowColor: MaterialStateProperty.all(const Color.fromARGB(0, 31, 197, 9)),
        //   elevation: MaterialStateProperty.all(0),
        //   padding: MaterialStateProperty.all(EdgeInsets.zero),
        //   shape: MaterialStateProperty.all(
        //     RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        // ),
        // ),
        onPressed: () {
          onPressed!();
        },
        child:
        
         widget!,
      ),
    );
  }
}
