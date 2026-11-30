import 'package:flutter/material.dart';

class XAlign extends StatelessWidget {
  Alignment? alignment;
  double? width;
  double? height;

  String? image;
  Widget? widget;
  XAlign({
    super.key,
    this.alignment,
    this.height,
    this.width,
    this.image,
    this.widget,
  });

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width * width!;
    double h = MediaQuery.of(context).size.height * height!;

    return Align(
      alignment: alignment!,

      child:
          widget ??
          Image.asset(image!, width: w, height: h, fit: BoxFit.contain),
    );
  }
}
