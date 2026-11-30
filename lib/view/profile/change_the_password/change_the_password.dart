import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/button_align_custom/button_align_custom.dart';
import 'package:wesal_app/core_widget/text_form_field/text_form_field_custom.dart';
import 'package:wesal_app/view/auth/ui/login/login.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/bottom_navigation_bar.dart';

class ChangeThePassword extends StatefulWidget {
  const ChangeThePassword({super.key});

  @override
  State<ChangeThePassword> createState() => _ChangeThePasswordState();
}

class _ChangeThePasswordState extends State<ChangeThePassword> {
  bool obSecure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: ColorManager.backgroundColorWhite,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Directionality(
          // textDirection: TextDirection.rtl,
          textDirection: Localizations.localeOf(context).languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(top: 30.h, left: 16.w, right: 16.w),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        TextManager.changePassword,
                        textAlign: TextAlign.start,
                        style: StyleTextManager.textStyle30w400Black(context),
                      ),
                    ],
                  ),
                  XTextFormField(
                    fillColor: Theme.of(context).scaffoldBackgroundColor,
                    vertical: 12.w,
                    obSecure: obSecure,
                    verticalContentPadding: 16.h,
                    colorBorder: ColorManager.colorgrayField,
                    text: TextManager.password,
                    hint: TextManager.hpassword,

                    keyboardType: TextInputType.visiblePassword,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          obSecure = !obSecure;
                        });
                      },
                      icon: SvgPicture.asset(
                        obSecure ? ImageManager.pass : ImageManager.passicon,
                      ),
                    ),
                    maxDigit: 9,
                  ),
                  XTextFormField(
                    fillColor: Theme.of(context).scaffoldBackgroundColor,
                    vertical: 12.w,
                    obSecure: obSecure,
                    verticalContentPadding: 16.h,
                    colorBorder: ColorManager.colorgrayField,
                    text: TextManager.confirmPassword,
                    hint: TextManager.hpassword,

                    keyboardType: TextInputType.visiblePassword,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          obSecure = !obSecure;
                        });
                      },
                      icon: SvgPicture.asset(
                        obSecure ? ImageManager.pass : ImageManager.passicon,
                      ),
                    ),
                    maxDigit: 9,
                  ),
                  ButtonAlignCustom(
                    text: TextManager.textContinue,
                    bottomPadding: 0.0.h,
                    TopPadding: 0.08.h,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("تم تغير كلمة السر بنجاح "),
                          duration: Duration(
                            seconds: 2,
                          ), // المدة اللي هتظهر فيها
                          backgroundColor: Colors.green, // لون الرسالة
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
