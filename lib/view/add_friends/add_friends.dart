import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/textbutton/textbutton.dart';
import 'package:wesal_app/view/add_friends/qr_scan/qr_scan.dart';
import 'package:wesal_app/view/profile/profile.dart';
import 'package:flutter/services.dart';

class AddFriends extends StatefulWidget {
  String? code;
  AddFriends({super.key, this.code});

  @override
  State<AddFriends> createState() => _AddFriendsState();
}

class _AddFriendsState extends State<AddFriends> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 35.h, left: 16.w, right: 16.w),
        child: Column(
          textDirection: Localizations.localeOf(context).languageCode == 'en'
              ? TextDirection.rtl
              : TextDirection.ltr,

          crossAxisAlignment: CrossAxisAlignment.end,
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

                  Spacer(),
                  XTextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => QRScanPage()),
                      );
                    },
                    widget: CircleAvatar(
                      radius: 25,
                      backgroundColor: ColorManager.colorAppBargray,
                      child: Icon(
                        Icons.qr_code,
                        size: 25,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: Theme.of(context).textTheme.bodyLarge?.color is Color
                    ? ColorManager.colorBox
                    : ColorManager.colorgrayText(context),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Directionality(
                textDirection:
                    Localizations.localeOf(context).languageCode == 'ar'
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: TextField(
                  cursorColor:
                      Theme.of(context).textTheme.bodyLarge?.color is Color
                      ? Theme.of(context).textTheme.bodyLarge!.color
                      : ColorManager.colorgrayText(context),
                  decoration: InputDecoration(
                    hintText: TextManager.findGroups,
                    hintStyle: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 16.sp,
                    ),
                    border: InputBorder.none,
                    icon: SvgPicture.asset(ImageManager.search),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              TextManager.addFriends,

              style: StyleTextManager.textStyle24w600(context),
            ),
            SizedBox(height: 24.h),

            // child:
            Text(
              TextManager.phoneNumber,
              style: StyleTextManager.textStyle18w400Gray(
                context,
              ).copyWith(color: Colors.grey[600]),
            ),

            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: Theme.of(context).textTheme.bodyLarge?.color is Color
                    ? ColorManager.colorBox
                    : ColorManager.colorgrayText(context),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Directionality(
                // textDirection: TextDirection.rtl,
                textDirection:
                    Localizations.localeOf(context).languageCode == 'ar'
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: TextField(
                  controller: TextEditingController(text: widget.code),
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(22),
                  ],
                  cursorColor:
                      Theme.of(context).textTheme.bodyLarge?.color is Color
                      ? Theme.of(context).textTheme.bodyLarge!.color
                      : ColorManager.colorgrayText(context),
                  decoration: InputDecoration(
                    hintText: TextManager.entePhoneNumber,

                    hintStyle: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 16.sp,
                    ),
                    border: InputBorder.none,
                    icon: SvgPicture.asset(ImageManager.search),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
