// import 'package:flutter/material.dart';

// class HelpPage extends StatelessWidget {
//   const HelpPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(child: Column(children: [
//         Text("help_page")
//       ])),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/phone_call_android_widget/phone_call_android_widget.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';

class EmergencyNumbersPage extends StatelessWidget {
  const EmergencyNumbersPage({Key? key}) : super(key: key);

  static final List<Map<String, String>> _numbers = [
    {'title': TextManager.emergencyGeneral, 'number': '999'},
    {'title': TextManager.trafficPolice, 'number': '993'},
    {'title': TextManager.ambulance, 'number': '997'},
    {'title': TextManager.civilDefense, 'number': '998'},
    {'title': TextManager.trafficPolice, 'number': '996'},
    {'title': TextManager.roadSecurity, 'number': '19966'},
    {'title': TextManager.citc, 'number': '911'},
    {'title': TextManager.passportsAuthority, 'number': '992'},
    {'title': TextManager.hajjMinistry, 'number': '1966'},
    {'title': TextManager.healthHotline, 'number': '937'},
  ];

  void _copyNumber(BuildContext context, String number) {
    Clipboard.setData(ClipboardData(text: number));
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('تم نسخ الرقم: $number')));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      // textDirection: TextDirection.rtl,
      textDirection: Localizations.localeOf(context).languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(top: 22.h, left: 12.w, right: 12.w),
            child: Column(
              children: [
                Row(
                  // textDirection:
                  //     Localizations.localeOf(context).languageCode == 'ar'
                  //     ? TextDirection.rtl
                  //     : TextDirection.ltr,
                  children: [
                    Text(
                      // 'أرقام الطوارئ - السعودية',
                      TextManager.emergencyNumbersSaudi,
                      style: StyleTextManager.textStyle20w500Black1Bold(
                        context,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      // textDirection:
                      //     Localizations.localeOf(context).languageCode == 'ar'
                      //     ? TextDirection.rtl
                      //     : TextDirection.ltr,
                      children: [
                        Icon(Icons.info_outline),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            // 'في حالة الطوارئ اتصل بالرقم المناسب أو انسخه واضغط لصقه في هاتفك.',
                            // textDirection:
                            //     Localizations.localeOf(context).languageCode ==
                            //         'ar'
                            //     ? TextDirection.rtl
                            //     : TextDirection.ltr,
                            TextManager.emergencyNote,

                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.separated(
                    itemCount: _numbers.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final item = _numbers[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          leading: CircleAvatar(
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.primary.withOpacity(0.1),
                            child: Icon(Icons.phone),
                          ),
                          title: Text(
                            // textDirection:
                            //     Localizations.localeOf(context).languageCode ==
                            //         'ar'
                            //     ? TextDirection.rtl
                            //     : TextDirection.ltr,
                            item['title'] ?? '',
                          ),
                          subtitle: Text(
                            // textDirection:
                            // Localizations.localeOf(context).languageCode ==
                            //     'ar'
                            // ? TextDirection.rtl
                            // : TextDirection.ltr,
                            item['number'] ?? '',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            // textDirection:
                            //     Localizations.localeOf(context).languageCode ==
                            //         'ar'
                            //     ? TextDirection.rtl
                            //     : TextDirection.ltr,
                            children: [
                              IconButton(
                                tooltip: 'نسخ',
                                onPressed: () =>
                                    _copyNumber(context, item['number'] ?? ''),
                                icon: const Icon(Icons.copy),
                              ),
                              const SizedBox(width: 4),
                              ElevatedButton.icon(
                                onPressed: () => makePhoneCall(
                                  context,
                                  item['number'] ?? '',
                                ),
                                icon: Icon(Icons.call),
                                label: Text(
                                  // textDirection:
                                  //     Localizations.localeOf(
                                  //           context,
                                  //         ).languageCode ==
                                  //         'ar'
                                  //     ? TextDirection.rtl
                                  //     : TextDirection.ltr,
                                  'اتصال',
                                ),
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          await makePhoneCall(context, '999');
                        },
                        icon: const Icon(Icons.local_phone),
                        label: Text(TextManager.emergencyNow),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
