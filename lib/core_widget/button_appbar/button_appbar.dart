import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';

class ButtonAppbar extends StatelessWidget {
  final bool isMakkahSelected;
  final String? textOne;
  final String? textTow;
  final Function(bool) onTabChange;

  const ButtonAppbar({
    super.key,
    required this.isMakkahSelected,
    required this.onTabChange,
    this.textOne,
    this.textTow,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          // المدينة
          GestureDetector(
            onTap: () => onTabChange(false),
            child: Container(
              padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.width * 0.05.w,
                right: MediaQuery.of(context).size.width * 0.05.w,
                top: MediaQuery.of(context).size.width * 0.03.w,
                bottom: MediaQuery.of(context).size.width * 0.03.w,
              ),
              decoration: BoxDecoration(
                color: !isMakkahSelected
                    ? ColorManager.colorText
                    : ColorManager.colorAppBargray,
                borderRadius: BorderRadius.horizontal(
                  left: Radius.circular(12),
                ),
              ),
              child: Text(
                textOne ?? TextManager.madinah,
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
          // مكة
          GestureDetector(
            onTap: () => onTabChange(true),
            child: Container(
              padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.width * 0.05.w,
                right: MediaQuery.of(context).size.width * 0.05.w,
                top: MediaQuery.of(context).size.width * 0.03.w,
                bottom: MediaQuery.of(context).size.width * 0.03.w,
              ),
              decoration: BoxDecoration(
                color: isMakkahSelected
                    ? ColorManager.colorText
                    : ColorManager.colorAppBargray,
                borderRadius: BorderRadius.horizontal(
                  right: Radius.circular(12),
                ),
              ),
              child: Text(
                textTow ?? TextManager.makkah,
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
