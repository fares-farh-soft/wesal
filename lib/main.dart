// import 'package:device_preview/device_preview.dart';
// import 'package:flutter/material.dart';
// import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
// import 'package:wesal_app/view/auth/ui/auth_screen/auth_screen.dart';
// import 'package:wesal_app/view/auth/ui/login/login.dart';
// import 'package:wesal_app/view/home/bottom_navigation_bar/bottom_navigation_bar.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:wesal_app/view/onboarding_ui/onboarding_screen/onboarding_screen.dart';
// import 'package:wesal_app/view/profile/profile.dart';
// import 'package:wesal_app/view/profile/theme_mode/theme_mode.dart';
// import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';

// import 'package:flutter/material.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';

// void main() {
//   runApp(
//     // DevicePreview(
//     // builder: (context) =>

//     ValueListenableBuilder<ThemeMode>(
//       valueListenable: themeNotifier,

//       builder: (context, currentMode, child) {
//         return ScreenUtilInit(
//           designSize: const Size(393, 852),
//           builder: (context, child) {
//             return MaterialApp(
//               themeMode: currentMode,

//               theme: ThemeData(
//                 brightness: Brightness.light,
//                 textSelectionTheme: TextSelectionThemeData(
//                   cursorColor: ColorManager.colorgray,
//                   selectionHandleColor: ColorManager.colorgray,
//                   selectionColor: ColorManager.colorgray.withOpacity(0.4),
//                 ),
//                 scaffoldBackgroundColor: ColorManager.backgroundColorWhite,
//                 appBarTheme: AppBarTheme(
//                   backgroundColor: ColorManager.backgroundColorWhiteAppBar,
//                   elevation: 0,

//                   iconTheme: IconThemeData(color: Colors.black),
//                   titleTextStyle: TextStyle(color: Colors.black),
//                 ),
//                 textTheme: TextTheme(
//                   bodyMedium: TextStyle(
//                     color: const Color.fromARGB(255, 0, 0, 0),
//                   ),
//                 ),
//               ),

//               darkTheme: ThemeData(
//                 brightness: Brightness.dark,
//                 textSelectionTheme: TextSelectionThemeData(
//                   cursorColor: ColorManager.colorgray,
//                   selectionHandleColor: ColorManager.colorgray,
//                   selectionColor: ColorManager.colorgray.withOpacity(0.4),
//                 ),
//                 // appBarTheme: AppBarTheme(
//                 //   backgroundColor: ColorManager.colorgrayText(context),

//                 //   iconTheme: IconThemeData(color: Colors.white),
//                 //   titleTextStyle: TextStyle(color: Colors.white, fontSize: 18),
//                 // ),
//                 textTheme: TextTheme(
//                   bodyMedium: TextStyle(
//                     color: ColorManager.colorTextAppThemeWhite,
//                     // color: ColorManager.colorgrayText(context),
//                   ),
//                   bodyLarge: TextStyle(color: ColorManager.colorTextDarkk1),
//                 ),

//                 bottomNavigationBarTheme: BottomNavigationBarThemeData(
//                   backgroundColor: ColorManager.colorgrayText(context),
//                   selectedItemColor: Colors.white,
//                   unselectedItemColor: Colors.grey,
//                 ),
//               ),
//               debugShowCheckedModeBanner: false,

//               // home: OnboardingScreen(),
//               home: HomeBottomNavBar(),
//             );
//           },
//         );
//       },
//       // ),
//     ),
//   );
// }

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/provider/locale_provider.dart';
import 'package:wesal_app/provider/theme_provider.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'package:wesal_app/view/onboarding_ui/onboarding_screen/onboarding_screen.dart';
import 'package:wesal_app/view/profile/profile.dart';
import 'package:wesal_app/view/profile/profile_screen/edit_profile/edit_profile.dart';
import 'package:wesal_app/view/profile/profile_screen/profile_screen.dart';
import 'package:wesal_app/view/profile/theme_mode/theme_mode.dart';
// صفحة اللغة
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final localeProvider = LocaleProvider();
  await localeProvider.loadLocale();

  final themeProvider = ThemeProvider();
  await themeProvider.loadTheme(); // ⬅️ تحميل الثيم من التخزين

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => localeProvider),
        ChangeNotifierProvider(create: (_) => themeProvider),
      ],
      child: const MyApp(),
    ),
  );
}

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   @override
//   State<MyApp> createState() => _MyAppState();

// ده اللي هنستخدمه في أي صفحة علشان نغير اللغة
// static _MyAppState? of(BuildContext context) =>
//     context.findAncestorStateOfType<_MyAppState>();
// }

// class _MyAppState extends State<MyApp> {
//   late Locale _locale;
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeProvider = Provider.of<LocaleProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    // @override
    // void initState() {
    //   super.initState();
    //   // خذ لغة الجهاز عند بداية التطبيق
    //   final systemLocale = WidgetsBinding.instance.window.locale;
    //   if (systemLocale.languageCode == 'ar') {
    //     _locale = const Locale('ar');
    //   } else {
    //     _locale = const Locale('en');
    //   }

    //   TextManager.setLocale(_locale); // حدث TextManager
    // }

    // void setLocale(Locale locale) {
    //   setState(() {
    //     _locale = locale;
    //     TextManager.setLocale(locale);
    //   });
    // }

    // Locale get currentLocale => _locale; // ✅ Getter للغة الحالية

    // @override
    // Widget build(BuildContext context) {
    // final localeProvider = Provider.of<LocaleProvider>(context);

    return ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (context, child) {
        return MaterialApp(
          // locale: _locale,
          locale: localeProvider.locale, // ✅ كده هتجيب اللغة من الـ Provider
          supportedLocales: const [Locale('en'), Locale('ar')],

          // supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],

          builder: (context, child) {
            return
            // Directionality(
            // textDirection: TextDirection.ltr,
            // child: child!,
            // textDirection: localeProvider.locale.languageCode == 'ar'
            //     ? TextDirection.rtl
            //     : TextDirection.ltr,
            // child:
            child!;
            // );
          },
          themeMode: themeProvider.themeMode,
          theme: ThemeData(
            brightness: Brightness.light,
            scaffoldBackgroundColor: ColorManager.backgroundColorWhite,
          ),
          darkTheme: ThemeData(brightness: Brightness.dark),
          debugShowCheckedModeBanner: false,
          home: OnboardingScreen(),
          // home: Profile(),
        );
      },
    );
  }
}
