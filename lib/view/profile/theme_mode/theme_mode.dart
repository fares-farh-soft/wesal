import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/provider/theme_provider.dart';

// ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.system);

class ThemeModePage extends StatefulWidget {
  const ThemeModePage({super.key});

  @override
  State<ThemeModePage> createState() => _ThemeModePage();
}

class _ThemeModePage extends State<ThemeModePage> {
  // final List<ThemeMode> modes = [
  //   ThemeMode.system,
  //   ThemeMode.light,
  //   ThemeMode.dark,
  // ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Directionality(
        textDirection: TextDirection.ltr,

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 25, right: 10),
            child: Column(
              // textDirection: TextDirection.rtl,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: SvgPicture.asset(
                        ImageManager.backIcon,
                        height: 24.h,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    Spacer(),

                    Text(
                      TextManager.modeApp,

                      style: StyleTextManager.textStyle30w400Black(context),
                    ),
                  ],
                ),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: sectionItem(
                    context,
                    TextManager.lightMode,
                    Icons.light_mode,
                    () {
                      themeProvider.setTheme(ThemeMode.light);
                    },
                  ),
                ),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: sectionItem(
                    context,
                    TextManager.darkMode,
                    Icons.dark_mode,
                    () {
                      themeProvider.setTheme(ThemeMode.dark);
                    },
                  ),
                ),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: sectionItem(
                    context,
                    TextManager.systemMode,
                    Icons.brightness_auto,
                    () {
                      themeProvider.setTheme(ThemeMode.system);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget sectionItem(
  BuildContext context,
  String title,
  IconData icon,
  Function()? onTap,
) {
  return ListTile(
    // trailing: const Icon(Icons.chevron_left),
    trailing: Icon(icon, color: ColorManager.colorButton),
    leading: Text(title, style: StyleTextManager.textStyle20w400Gray(context)),

    onTap: onTap,
  );
}
