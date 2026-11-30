import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';

class TransportOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;
  final String? minutes;

  const TransportOption({
    super.key,

    required this.title,
    required this.subtitle,
    required this.iconPath,
    required this.isSelected,
    required this.onTap,

    this.minutes,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // الكونتينر الأساسي
          Container(
            width: 150.w,
            height: 70.h,
            decoration: BoxDecoration(
              color: isSelected ? ColorManager.colorButton : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                width: 2,
                color: isSelected ? Colors.transparent : Colors.grey.shade400,
              ),
            ),
            child: TextButton(
              onPressed: onTap,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // SizedBox(height: 8.h),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Text(
                        //   title,
                        //   style: StyleTextManager.textStyle16w400White.copyWith(
                        //     color: isSelected
                        //         ? Colors.white
                        //         : ColorManager.colorgrayText(context),
                        //   ),
                        // ),
                        // SizedBox(height: 4.h),
                        Text(
                          subtitle,
                          textDirection: TextDirection.rtl,
                          style: StyleTextManager.textStyle16w400White.copyWith(
                            color: isSelected
                                ? Colors.white
                                : ColorManager.colorgrayText(context),
                          ),
                          // maxLines: 3, // ⬅️ أقصى عدد سطور
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 5.w),
                  SvgPicture.asset(
                    iconPath,
                    height: 30.h,
                    color: isSelected
                        ? Colors.white
                        : ColorManager.colorgrayText(context),
                  ),
                ],
              ),
            ),
          ),

          if (isSelected && minutes != null)
            Positioned(
              top: -20, // يخليه فوق
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    minutes!,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
