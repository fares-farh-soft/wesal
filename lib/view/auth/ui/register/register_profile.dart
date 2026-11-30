import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/button_align_custom/button_align_custom.dart';
import 'package:wesal_app/core_widget/text_form_field/text_form_field_custom.dart';
import 'package:wesal_app/core_widget/upload_image/upload_image.dart';
import 'package:wesal_app/view/auth/ui/login/login.dart';

class RegisterProfile extends StatefulWidget {
  const RegisterProfile({super.key});

  @override
  State<RegisterProfile> createState() => _RegisterProfileState();
}

class _RegisterProfileState extends State<RegisterProfile> {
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
                      TextManager.createNewAccount,
                      textAlign: TextAlign.start,
                      style: StyleTextManager.textStyle30w400Black(context),
                    ),
                  ],
                ),

                UploadImage(),
                XTextFormField(
                  vertical: 12.w,
                  fillColor: Theme.of(context).scaffoldBackgroundColor,
                  colorBorder: ColorManager.colorgrayField,
                  verticalContentPadding: 16.h,
                  text: TextManager.accountName,
                  hint: TextManager.enteraccountName,
                  keyboardType: TextInputType.text,
                ),
                XTextFormField(
                  maxDigit: 15,
                  vertical: 12.w,
                  fillColor: Theme.of(context).scaffoldBackgroundColor,
                  colorBorder: ColorManager.colorgrayField,
                  verticalContentPadding: 16.h,
                  text: TextManager.phoneNumber,
                  hint: TextManager.writePhoneNumber,
                  keyboardType: TextInputType.number,
                ),

                ButtonAlignCustom(
                  text: TextManager.textContinue,
                  bottomPadding: 0.0.h,
                  TopPadding: 0.10.h,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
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
