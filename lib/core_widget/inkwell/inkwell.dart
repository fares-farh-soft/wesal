import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class XInkwell extends StatelessWidget {
  final String? text;
  final String? textt;

  final Function? onTap;
  final double? size;
  final IconData? icondata;
  final double? height;
  final Widget? widget;
  final double? fontSize;
  final Color? color;

  const XInkwell({
    super.key,
    this.text,
    this.textt,
    this.onTap,
    this.icondata,
    this.widget,
    this.height = 50,
    this.size = 30,
    this.fontSize,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap!();
      },
      child: SizedBox(
        height: height!.h,
        child: Row(
          children: [
            Icon(icondata, color: color, size: size!.sp),
            SizedBox(width: 5.w),
            Text(
              text!,
              style: TextStyle(
                fontSize: fontSize ?? 14.sp,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
