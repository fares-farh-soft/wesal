import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/button_align_custom/button_align_custom.dart';
import 'package:wesal_app/main.dart';
import 'package:wesal_app/provider/locale_provider.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/bottom_navigation_bar.dart';

class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    // final appState = MyApp.of(context)!;
    final provider = Provider.of<LocaleProvider>(context);
    return
    // Scaffold(
    // appBar: AppBar(title: const Text("تغيير اللغة")),
    // body: Center(
    // child: ElevatedButton(
    //   onPressed: () {
    //     final appState = MyApp.of(context)!;
    //     final newLocale = appState.currentLocale.languageCode == 'ar'
    //         ? const Locale('en')
    //         : const Locale('ar');
    //     appState.setLocale(newLocale); // يحدث الـ MaterialApp
    //     TextManager.setLocale(newLocale); // يحدث TextManager
    //   },
    // child:
    Scaffold(
      appBar: AppBar(title: const Text("تغيير اللغة")),
      body: Center(
        child: ListTile(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) {
                return Dialog(
                  backgroundColor:
                      Theme.of(context).brightness == Brightness.dark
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
                        // Image.asset(ImageManager.fon, fit: BoxFit.cover),

                        // Text(
                        //   TextManager.bookedSuccessfully,
                        //   style: StyleTextManager.textStyle20w400Gray(
                        //     context,
                        //   ),
                        //   textAlign: TextAlign.center,
                        // ),
                        ButtonAlignCustom(
                          bottomPadding: 0.01.h,
                          TopPadding: 0.02.h,

                          onPressed: () {
                            // final appState = MyApp.of(context)!;
                            // // const newLocale = Locale('en'); // اللغة العربية
                            // provider.setLocale(
                            //   provider.locale.languageCode == 'en'
                            //       ? const Locale('ar')
                            //       : const Locale('en'),
                            // );
                            final provider = Provider.of<LocaleProvider>(
                              context,
                              // listen: false,
                            );
                            provider.setLocale(
                              provider.locale.languageCode == 'ar'
                                  ? const Locale('en')
                                  : const Locale('ar'),
                            );

                            // appState.setLocale(newLocale); // يحدث MaterialApp
                            // TextManager.setLocale(
                            // newLocale,
                            // ); // يحدث TextManager
                          },

                          // text: TextManager.HomePage,
                          text: "He",
                        ),
                        const SizedBox(height: 20),
                        ButtonAlignCustom(
                          bottomPadding: 0.01.h,
                          TopPadding: 0.02.h,

                          onPressed: () {
                            // final appState = MyApp.of(context)!;
                            // const newLocale = Locale('ar'); // اللغة العربية
                            // appState.setLocale(newLocale); // يحدث MaterialApp
                            // TextManager.setLocale(
                            //   newLocale,
                            // ); // يحدث TextManager
                            final provider = Provider.of<LocaleProvider>(
                              context,
                              // listen: false,
                            );
                            provider.setLocale(const Locale('ar'));
                          },

                          // text: TextManager.HomePage,
                          text: "re",
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

// Text(
            // TextManager.lang == 'ar'
                // ? "Switch to English"
                // : "التبديل إلى العربية",
          // ),


          
    // return Scaffold(
    //   appBar: AppBar(title: const Text("تغيير اللغة")),
    //   body: Center(
    //     child: ElevatedButton(
    //       onPressed: () {
    //         final appState = MyApp.of(context)!;
    //         final newLocale = appState.currentLocale.languageCode == 'ar'
    //             ? const Locale('en')
    //             : const Locale('ar');

    //         appState.setLocale(newLocale); // يحدث الـ MaterialApp
          //   TextManager.setLocale(newLocale); // يحدث TextManager
          // },