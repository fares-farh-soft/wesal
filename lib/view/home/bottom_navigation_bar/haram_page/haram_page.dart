import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/button_appbar/button_appbar.dart';
import 'package:wesal_app/core_widget/textbutton/textbutton.dart';
import 'package:wesal_app/view/haram/city_haram/city_haram.dart';
import 'package:wesal_app/view/haram/mecca_haram/mecca_haram.dart';
import 'package:wesal_app/view/profile/profile.dart';

class HaramPage extends StatefulWidget {
  const HaramPage({super.key});

  @override
  State<HaramPage> createState() => _HaramPageState();
}

bool isMakkahSelected = true;

class _HaramPageState extends State<HaramPage> {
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
              // textDirection: TextDirection.rtl,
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
                            TextManager.sanctuaryServices,

                            style: StyleTextManager.textStyle30w400Black(
                              context,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // SizedBox(height: 20),
                    isMakkahSelected ? MeccaHaram() : CityHaram(),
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
