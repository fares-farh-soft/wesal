import 'package:flutter/material.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/view/profile/profile.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core_widget/textbutton/textbutton.dart';
import 'package:wesal_app/core_widget/button_appbar/button_appbar.dart';
import 'package:wesal_app/view/srevices/city_servise/city_servise.dart';
import 'package:wesal_app/view/srevices/mecca_servise/mecca_servise.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';

class ServicesPage extends StatefulWidget {
  const ServicesPage({super.key});

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  bool isMakkahSelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: ColorManager.backgroundColorWhite,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 25, left: 5).h.w,
            child: Row(
              children: [
                XTextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Profile()),
                    );
                  },
                  widget: CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage(ImageManager.profile_image),
                  ),
                ),

                SizedBox(width: MediaQuery.of(context).size.width * 0.11.w),
                ButtonAppbar(
                  isMakkahSelected: isMakkahSelected,
                  onTabChange: (bool selected) {
                    setState(() {
                      isMakkahSelected = selected;
                    });
                  },
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(right: 16, left: 16).w,
            child: Directionality(
              textDirection:
                  Localizations.localeOf(context).languageCode == 'ar'
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 24, top: 24).h,
                          child: Text(
                            TextManager.services,
                            style: StyleTextManager.textStyle30w400Black(
                              context,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // SizedBox(height: 20),
                    isMakkahSelected ? ServicesMecca() : ServicesCity(),
                    // ServicesCity(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
