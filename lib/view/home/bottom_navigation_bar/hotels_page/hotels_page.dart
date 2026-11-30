import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core_widget/button_appbar/button_appbar.dart';
import 'package:wesal_app/core_widget/textbutton/textbutton.dart';
import 'package:wesal_app/view/hotels/city_hotels/city_hotels.dart';
import 'package:wesal_app/view/hotels/mecca_hotels/mecca_hotels.dart';
import 'package:wesal_app/view/profile/profile.dart';

class HotelsPage extends StatefulWidget {
  const HotelsPage({super.key});

  @override
  State<HotelsPage> createState() => _HaramPageState();
}

bool isMakkahSelected = true;

class _HaramPageState extends State<HotelsPage> {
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

          isMakkahSelected ? MeccaHotels() : CityHotels(),
        ],
      ),
    );
  }
}
