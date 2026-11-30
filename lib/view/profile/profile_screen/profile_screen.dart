import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/email_android_widget/email_android_widget.dart';
import 'package:wesal_app/core/phone_call_android_widget/phone_call_android_widget.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/button_align_custom/button_align_custom.dart';
import 'package:wesal_app/view/auth/ui/login/forget_password/forget_password_tow.dart';
import 'package:wesal_app/view/chat/chat.dart';
import 'package:wesal_app/view/profile/my_friends/my_friends.dart';
import 'package:wesal_app/view/profile/profile_screen/edit_profile/edit_profile.dart';

class ProfileScreen extends StatefulWidget {
  final bool fromFriends;
  final bool fromChat;

  const ProfileScreen({
    super.key,
    this.fromFriends = false,
    this.fromChat = false,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

// Future<void> makePhoneCall(BuildContext context, String number) async {
//   final Uri telUri = Uri(scheme: 'tel', path: number);
//   try {
//     if (!await launchUrl(telUri)) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('تعذر إجراء المكالمة')));
//     }
//   } catch (e) {
//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text('خطأ: \$e')));
//   }
// }

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Directionality(
        textDirection: TextDirection.ltr,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,

            children: [
              // Cover image
              Container(
                height: 300.h,
                child: Stack(
                  children: [
                    Image.asset(
                      ImageManager.pngtree,
                      height: 230.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),

                    Positioned(
                      // bottom: -30,
                      left: 18,
                      top: 170,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          CircleAvatar(
                            radius: 58.r,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 58,
                              backgroundImage: AssetImage(
                                // ImageManager.imageProfileTow,
                                ImageManager.profile_image,
                              ),
                            ),
                          ),
                          widget.fromChat == false
                              ? IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => EditProfile(),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.edit),
                                )
                              : IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Chat(),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.chat),
                                ),
                          IconButton(
                            onPressed: () {
                              // makePhoneCall(context);
                              // makePhoneCall;
                              makePhoneCall(context, '+201123456789');
                            },

                            icon: Icon(Icons.call),
                          ),
                          IconButton(
                            onPressed: makeEmail,

                            icon: const Icon(Icons.mail),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 42.h,
                      left: 16.w,
                      child: CircleAvatar(
                        radius: 23.r,
                        backgroundColor: Colors.black.withOpacity(0.25),
                        child: IconButton(
                          icon: SvgPicture.asset(
                            ImageManager.backIcon,
                            height: 24.h,
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Name & Job Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  TextManager.lastName,

                  maxLines: 2,

                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ).w,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 2,
                child: SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      textDirection:
                          Localizations.localeOf(context).languageCode == 'en'
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          TextManager.personalInfo,
                          style: StyleTextManager.textStyle18w400Black(
                            context,
                          ).copyWith(fontSize: 22.sp),
                        ),
                        SizedBox(height: 14.h),
                        _buildItem(
                          TextManager.nationality,
                          "سعودي",
                          StyleTextManager.textStyle19w500(context),
                          StyleTextManager.textStyle18w400Black(
                            context,
                          ).copyWith(
                            fontSize: 16,
                            color: ColorManager.colorText,
                          ),
                          TextManager.idNumber,
                          "37865685",
                          StyleTextManager.textStyle19w500(context),
                          StyleTextManager.textStyle18w400Black(
                            context,
                          ).copyWith(
                            fontSize: 16,
                            color: ColorManager.colorText,
                          ),
                        ),

                        SizedBox(height: 26.h),
                        _buildItem(
                          TextManager.phoneNumber,
                          "+201123456789",
                          StyleTextManager.textStyle19w500(context),
                          StyleTextManager.textStyle18w400Black(
                            context,
                          ).copyWith(
                            fontSize: 16,
                            color: ColorManager.colorText,
                          ),
                          TextManager.birthDate,
                          "3/3/2000",
                          StyleTextManager.textStyle19w500(context),
                          StyleTextManager.textStyle18w400Black(
                            context,
                          ).copyWith(
                            fontSize: 16,
                            color: ColorManager.colorText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (!widget.fromFriends)
                ButtonAlignCustom(
                  text: TextManager.editData,
                  bottomPadding: 0.0.h,
                  TopPadding: 0.08.h,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EditProfile(),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItem(
    String title1,
    String value1,
    TextStyle style1,
    TextStyle style11_2,

    String title2,
    String value2,
    TextStyle style2,
    TextStyle style2_2,
  ) {
    return Row(
      textDirection: Localizations.localeOf(context).languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,

      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,

          children: [
            Text(title1, style: style1),
            Text(value1, style: style11_2),
          ],
        ),

        SizedBox(width: MediaQuery.of(context).size.width * 0.20.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,

          children: [
            Text(title2, style: style2),
            Text(value2, style: style2_2),
          ],
        ),
      ],
    );
  }
}
