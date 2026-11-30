import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/button_align_custom/button_align_custom.dart';
import 'package:wesal_app/core_widget/nationality_dropdown/nationality_dropdown.dart';
import 'package:wesal_app/core_widget/text_form_field/text_form_field_custom.dart';
import 'package:wesal_app/core_widget/upload_image/upload_image.dart';
import 'package:wesal_app/view/auth/ui/login/forget_password/forget_password_tow.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  File? imageFile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Directionality(
        textDirection: Localizations.localeOf(context).languageCode == 'ar'
            ? TextDirection.rtl
            : TextDirection.ltr,
        child: Padding(
          padding: EdgeInsets.only(top: 25, right: 16, left: 16, bottom: 12),
          child: ListView(
            children: [
              Text(
                TextManager.profile,

                style: StyleTextManager.textStyle30w400Black(context),
              ),

              SizedBox(height: 12.h),
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 58.r,
                      backgroundImage: AssetImage(ImageManager.profile_image),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,

                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              CircleAvatar(
                                radius: 22.r,
                                backgroundColor: ColorManager.colorButton,
                                child: IconButton(
                                  onPressed: () async {
                                    // UploadImage();
                                    final pickedFile = await ImagePicker()
                                        .pickImage(source: ImageSource.gallery);

                                    if (pickedFile != null) {
                                      setState(() {
                                        imageFile = File(pickedFile.path);
                                      });
                                    }
                                  },
                                  icon: const Icon(Icons.camera_alt_outlined),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              XTextFormField(
                fillColor: Theme.of(context).scaffoldBackgroundColor,
                vertical: 8.w,
                label: "شركة وصال",
                verticalContentPadding: 16.h,
                colorBorder: ColorManager.colorgrayField,
                text: TextManager.name,
                hint: "شركة وصال",

                keyboardType: TextInputType.visiblePassword,
              ),
              XTextFormField(
                fillColor: Theme.of(context).scaffoldBackgroundColor,
                vertical: 8.w,
                verticalContentPadding: 16.h,
                colorBorder: ColorManager.colorgrayField,
                text: TextManager.nationality,
                label: "سعودي",
                hint: "سعودي",
                keyboardType: TextInputType.visiblePassword,
              ),
              XTextFormField(
                fillColor: Theme.of(context).scaffoldBackgroundColor,
                vertical: 8.w,
                verticalContentPadding: 16.h,
                colorBorder: ColorManager.colorgrayField,
                text: TextManager.idNumber,
                hint: "37865685",
                label: "37865685",
                keyboardType: TextInputType.visiblePassword,
              ),
              XTextFormField(
                vertical: 12.w,

                // fillColor: Theme.of(context).scaffoldBackgroundColor,
                colorBorder: ColorManager.colorgrayField,
                text: TextManager.birthDate,
                keyboardType: TextInputType.text,
                gestureDetector: false,
                hintTextGestureDetector: TextManager.selectDateBirth,
              ),

              ButtonAlignCustom(
                text: TextManager.textContinue,
                bottomPadding: 0.0.h,
                TopPadding: 0.08.h,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
