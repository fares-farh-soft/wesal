import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/font_manager/font_manager.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';

class OnboardingWidget extends StatelessWidget {
  String? image;
  String? textTitle;
  String? textBody;
  String? textButton;
  Function? onPressedNext;
  Alignment? alignmentImage;

  double? rightTitle;
  double leftBody;
  double rightBody;

  OnboardingWidget({
    super.key,
    this.rightTitle,
    this.leftBody = 0.01,
    this.rightBody = 0.42,
    this.alignmentImage,
    this.image,
    this.textTitle,
    this.textBody,
    this.textButton,

    this.onPressedNext,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Align(
          alignment: alignmentImage ?? Alignment.topRight,
          child: SizedBox(
            width: MediaQuery.of(context).size.width * 0.7.w,
            height: MediaQuery.of(context).size.height * 0.8.h,
            child: Image.asset(image!, fit: BoxFit.fitHeight),
          ),
        ),

        Padding(
          padding: EdgeInsets.only(
            left: MediaQuery.of(context).size.width * leftBody.w,
            right: MediaQuery.of(context).size.width * rightBody.w,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                textTitle!,
                textAlign: TextAlign.right,
                style: StyleTextManager.textStyle20w500Black1Bold(
                  context,
                ).copyWith(color: ColorManager.colorText),
                //  TextStyle(
                // color: ColorManager.colorText,
                //   fontSize: MediaQuery.of(context).size.width * 0.06.w,
                //   fontFamily: FontsManager.gretaArabic,
                //   fontWeight: FontWeight.w500,
                // ),
              ),

              Text(
                textAlign: TextAlign.right,
                textBody!,
                style: StyleTextManager.textStyle16w400Gray(context),
                // TextStyle(
                //   color: ColorManager.colorgray,
                //   fontSize: MediaQuery.of(context).size.width * 0.04.w,
                //   fontFamily: FontsManager.gretaArabic,
                //   fontWeight: FontWeight.w400,
                // ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
