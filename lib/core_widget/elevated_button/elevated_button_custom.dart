import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';

class XElevatedButton extends StatelessWidget {
  final String? text;
  final double? textsize;
  final Function? onPressed;
  final double? radius;
  final double? width;
  final double? height;
  final double? elevation;
  final Color? colors;
  final Color? textColor;
  final double? fontSize;
  final Widget? widget;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderwidth;
  final double? vertical;
  final double? horizontal;
  final FontWeight? fontWeight;
  final bool? disable;

  const XElevatedButton({
    this.disable = true,
    super.key,
    this.text,
    this.onPressed,
    this.radius = 8,
    this.width = 343,
    this.height = 48,
    this.elevation = 0,
    this.colors,
    this.fontSize,
    this.textColor = ColorManager.colorText,
    this.borderColor,
    this.widget,
    this.backgroundColor = ColorManager.colorButton,
    this.fontWeight,
    this.borderwidth = 1,
    this.textsize,
    this.vertical,
    this.horizontal,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: vertical ?? 0,
        horizontal: horizontal ?? 0,
      ),
      child: ElevatedButton(
        onPressed: () {
          onPressed!();
        },
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius!.r),
            side: BorderSide(
              color: borderColor ?? Colors.transparent,
              width: borderwidth!,
            ),
          ),
          backgroundColor: backgroundColor,
          elevation: elevation,
          textStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: fontSize!.sp,
          ),
          fixedSize: Size(width!, height!.h),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // icondata ??
            widget ??
                Text(
                  "$text",
                  style: TextStyle(
                    color: textColor,
                    fontSize: textsize?.sp ?? fontSize!.sp,
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
