import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wesal_app/core_widget/button_align_custom/button_align_custom.dart';
import 'package:wesal_app/core_widget/textbutton/textbutton.dart';
import 'package:wesal_app/main.dart';
import 'package:wesal_app/provider/locale_provider.dart';
import 'package:wesal_app/view/auth/ui/auth_screen/auth_screen.dart';
import 'package:wesal_app/view/auth/ui/login/login.dart';
import 'package:wesal_app/view/friends/friends/friends.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/friends_page/friends_page.dart';
import 'package:wesal_app/view/profile/Info_page/Info_page.dart';
import 'package:wesal_app/view/profile/change_the_password/change_the_password.dart';
import 'package:wesal_app/view/profile/emergency_numbers_page/emergency_numbers_page.dart';

import 'package:wesal_app/view/profile/language/language.dart';
import 'package:wesal_app/view/profile/my_friends/my_friends.dart';
import 'package:wesal_app/view/profile/profile_screen/edit_profile/edit_profile.dart';
import 'package:wesal_app/view/profile/profile_screen/profile_screen.dart';
import 'package:wesal_app/view/profile/theme_mode/theme_mode.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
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
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 25, right: 16, left: 16),

              child: Row(
                children: [
                  Text(
                    TextManager.profile,

                    style: StyleTextManager.textStyle30w400Black(context),
                  ),
                  Spacer(),

                  // IconButton(
                  //   icon: SvgPicture.asset(ImageManager.backIcon, height: 24.h),
                  //   onPressed: () {
                  //     Navigator.pop(context);
                  //   },
                  // ),
                  XTextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProfileScreen(),
                        ),
                      );
                    },
                    widget: CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage(ImageManager.profile_image),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(thickness: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                TextManager.aboutTheApp,
                style: StyleTextManager.textStyle20w400Gray(context),
              ),
            ),
            sectionItem(
              context,
              Icons.info_outline,
              TextManager.aboutTheAppText,
              InfoPage(),
            ),

            section(
              context,
              Icons.language,
              TextManager.language,
              // LanguagePage(),
              ThemeModePage(),
            ),
            sectionItem(
              context,
              Icons.dark_mode,
              TextManager.modeApp,

              ThemeModePage(),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Divider(thickness: 1),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
              child: Text(
                TextManager.settings,
                style: StyleTextManager.textStyle20w400Gray(context),
              ),
            ),

            sectionItem(
              context,
              Icons.person,
              TextManager.profile,

              ProfileScreen(),
            ),
            sectionItem(
              context,
              Icons.person_add_alt,
              TextManager.allFriends,
              MyFriends(),
            ),
            // sectionItem(
            //   context,
            //   Icons.groups,
            //   TextManager.allGroups,
            //   const GroupsPage(),
            // ),
            sectionItem(
              context,
              Icons.business,
              TextManager.myHotels,
              const MyHotelsPage(),
            ),
            sectionItem(
              context,
              Icons.emergency,
              TextManager.emergencyNumbers,

              const EmergencyNumbersPage(),
            ),
            sectionItem(
              context,
              Icons.lock_outline,
              TextManager.changePasswordText,
              const ChangeThePassword(),
            ),
            sectionItem(
              context,

              Icons.logout,
              TextManager.logout,

              const LogoutPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget section(
    BuildContext context,
    IconData icon,
    String title,
    Widget destinationPage,
  ) {
    return ListTile(
      leading: Icon(icon, color: ColorManager.colorButton),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      // trailing: const Icon(Icons.chevron_left),
      onTap: () {
        if (title == TextManager.language) {
          // بدل الـ push هنا نعرض الـ Dialog

          showDialog(
            context: context,
            builder: (context) {
              final provider = Provider.of<LocaleProvider>(context);
              return Dialog(
                backgroundColor: Theme.of(context).brightness == Brightness.dark
                    ? ColorManager.colorDark
                    : ColorManager.colorWhite,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24).r,
                ),
                child: Padding(
                  padding: EdgeInsets.all(26).w,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 20),
                      Text(
                        TextManager.languageChange,
                        style: StyleTextManager.textStyle20w400Gray(context),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: ButtonAlignCustom(
                              bottomPadding: 0.01.h,
                              TopPadding: 0.02.h,
                              onPressed: () {
                                final provider = Provider.of<LocaleProvider>(
                                  context,
                                  listen: false,
                                );

                                provider.setLocale(
                                  provider.locale.languageCode == 'ar'
                                      ? const Locale('en')
                                      : const Locale('ar'),
                                );

                                Navigator.pop(
                                  context,
                                ); // قفل الـ Dialog بعد التغيير
                              },
                              text: provider.locale.languageCode == 'ar'
                                  ? "English"
                                  : "العربية",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destinationPage),
          );
        }
      },
    );
  }

  Widget sectionItem(
    BuildContext context,
    IconData icon,
    String title,
    Widget destinationPage,
  ) {
    return ListTile(
      leading: Icon(icon, color: ColorManager.colorButton),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      // trailing: const Icon(Icons.chevron_left),
      onTap: () {
        if (title == TextManager.logout) {
          // بدل الـ push هنا نعرض الـ Dialog

          showDialog(
            context: context,
            builder: (context) {
              return Dialog(
                backgroundColor: Theme.of(context).brightness == Brightness.dark
                    ? ColorManager.colorDark
                    : ColorManager.colorWhite,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24).r,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 20),
                      Text(
                        TextManager.shareLogout,
                        style: StyleTextManager.textStyle20w400Gray(context),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: ButtonAlignCustom(
                              backgroundColor:
                                  Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? ColorManager.colorDark
                                  : ColorManager.colorWhite,
                              borderwidth: 1,
                              bottomPadding: 0.01.h,
                              TopPadding: 0.02.h,

                              onPressed: () {
                                Navigator.pop(context);
                              },
                              textColor: ColorManager.colorText,
                              text: TextManager.no,
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: ButtonAlignCustom(
                              bottomPadding: 0.01.h,
                              TopPadding: 0.02.h,
                              onPressed: () {
                                Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                    builder: (context) => AuthScreen(),
                                  ),
                                  (Route<dynamic> route) => false,
                                );
                              },

                              text: TextManager.yes,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destinationPage),
          );
        }
      },
    );
  }
}

// class InfoPage extends StatelessWidget {
//   const InfoPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return pageTemplate(context, "معلومات عن التطبيق");
//   }
// }

class PopularMessagesPage extends StatelessWidget {
  const PopularMessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return pageTemplate(context, "الرسالة الأكثر شيوعاً");
  }
}

// class EditProfilePage extends StatelessWidget {
//   const EditProfilePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return pageTemplate(context, "تعديل البيانات");
//   }
// }

// class FriendsPagee extends StatelessWidget {
//   const FriendsPagee({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return pageTemplate(context, "الأصدقاء");
//   }
// }

// class FriendsPag extends StatelessWidget {
//   const FriendsPag({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return pageTemplate(context, "الاصدقاء");
//   }
// }

// class GroupsPage extends StatelessWidget {
//   const GroupsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return pageTemplate(context, "المجموعات");
//   }
// }

class MyHotelsPage extends StatelessWidget {
  const MyHotelsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return pageTemplate(context, "الفنادق الخاصة بي");
  }
}

// class HelpPage extends StatelessWidget {
//   const HelpPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return pageTemplate(context, "المساعدة");
//   }
// }

// class ChangePasswordPage extends StatelessWidget {
//   const ChangePasswordPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return pageTemplate(context, "تغيير كلمة المرور");
//   }
// }

class LogoutPage extends StatelessWidget {
  const LogoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              backgroundColor: Theme.of(context).brightness == Brightness.dark
                  ? ColorManager.colorDark
                  : ColorManager.colorWhite,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24).r,
              ),
              child: Padding(
                padding: EdgeInsets.all(26).w,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(ImageManager.fon, fit: BoxFit.cover),
                    const SizedBox(height: 20),
                    Text(
                      TextManager.bookedSuccessfully,
                      style: StyleTextManager.textStyle20w400Gray(context),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    ButtonAlignCustom(
                      bottomPadding: 0.01.h,
                      TopPadding: 0.02.h,

                      onPressed: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const HomeBottomNavBar(),
                          ),
                          (Route<dynamic> route) => false,
                        );
                      },
                      // text: TextManager.HomePage,
                      text: "HomePage",
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// Widget عام لشكل الصفحات
Widget pageTemplate(BuildContext context, String title) {
  return Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(
      child: Text("صفحة $title", style: const TextStyle(fontSize: 24)),
    ),
  );
}
