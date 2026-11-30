import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/button_align_custom/button_align_custom.dart';
import 'package:wesal_app/core_widget/nationality_dropdown/nationality_dropdown.dart';
import 'package:wesal_app/core_widget/radio_buttons/radio_buttons.dart';
import 'package:wesal_app/core_widget/text_form_field/text_form_field_custom.dart';
import 'package:wesal_app/core_widget/textbutton/textbutton.dart';
import 'package:wesal_app/view/auth/ui/login/forget_password/forget_password.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/bottom_navigation_bar.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool obSecure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: ColorManager.backgroundColorWhite,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Directionality(
        // textDirection: TextDirection.rtl,
        textDirection: Localizations.localeOf(context).languageCode == 'ar'
            ? TextDirection.rtl
            : TextDirection.ltr,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                Row(
                  // textDirection:
                  //     Localizations.localeOf(context).languageCode == 'en'
                  //     ? TextDirection.rtl
                  //     : TextDirection.ltr,
                  textDirection: TextDirection.rtl,

                  children: [
                    Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: IconButton(
                        icon: SvgPicture.asset(
                          ImageManager.backIcon,
                          height: 24,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      TextManager.login,
                      textAlign: TextAlign.start,
                      style: StyleTextManager.textStyle30w400Black(context),
                    ),
                  ],
                ),
                NationalityDropdown(),
                // Row(
                //   children: [
                // buildCustomRadio(
                //   lable1: TextManager.passportNumber,
                //   lable2: TextManager.iDNumber,
                //   vertical: 14,
                // ),
                DocumentInputWidget(),
                // ],
                // ),
                // XTextFormField(
                //   maxDigit: 9,
                //   vertical: 12.w,
                //   fillColor: ColorManager.colorgrayField,
                //   colorBorder: ColorManager.colorgrayField,
                //   verticalContentPadding: 16.h,
                //   text: TextManager.iDNumber,
                //   hint: TextManager.iDNumber,
                //   keyboardType: TextInputType.text,
                // ),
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
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    XTextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ForgetPassword(),
                          ),
                        );
                      },
                      widget: Text(
                        TextManager.forgotPassword,
                        style: StyleTextManager.textStyle16w400Gray(
                          context,
                        ).copyWith(color: ColorManager.colorText),
                      ),
                    ),
                  ],
                ),
                ButtonAlignCustom(
                  text: TextManager.textContinue,
                  bottomPadding: 0.0.h,
                  TopPadding: 0.06.h,
                  onPressed: () async {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomeBottomNavBar(),
                      ),
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
