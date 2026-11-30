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
import 'package:wesal_app/view/auth/ui/login/forget_password/forget_password_tow.dart';

enum DocumentType { passport, id }

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  // String selectedDocument = "passport";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resizeToAvoidBottomInset: true,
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
                      TextManager.changePassword,
                      textAlign: TextAlign.start,
                      style: StyleTextManager.textStyle30w400Black(context),
                    ),
                  ],
                ),

                NationalityDropdown(),
                DocumentInputWidget(),

                // // obSecure == false
                // // DocumentType.passport == DocumentType.id
                // XTextFormField(
                //   vertical: 12.w,
                //   fillColor: Theme.of(context).scaffoldBackgroundColor,
                //   colorBorder: ColorManager.colorgrayField,
                //   verticalContentPadding: 16.h,
                //   text: TextManager.passportNumber,
                //   hint: TextManager.passportNumber,
                //   keyboardType: TextInputType.text,
                // ),

                // SizedBox(height: 10),
                ButtonAlignCustom(
                  text: TextManager.textContinue,
                  bottomPadding: 0.0.h,
                  TopPadding: 0.08.h,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ForgetPasswordTow(),
                      ),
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
