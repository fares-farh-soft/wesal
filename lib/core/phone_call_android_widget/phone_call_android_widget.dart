// import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
// import 'package:url_launcher/url_launcher.dart';

// void makePhoneCall() async {
//   final Uri url = Uri.parse("tel:${TextManager.phoneNumber}");
//   if (await canLaunchUrl(url)) {
//     await launchUrl(url);
//   } else {
//     print("لا يمكن فتح تطبيق الهاتف");
//   }
// }

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// void makePhoneCall(BuildContext context) async {
//   final Uri phoneUri = Uri(scheme: 'tel', path: "+201123456789");

//   if (await canLaunchUrl(phoneUri)) {
//     await launchUrl(phoneUri, mode: LaunchMode.externalApplication);

//     // لو اشتغل الاتصال
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text("تم فتح تطبيق الهاتف بنجاح"),
//         duration: Duration(seconds: 2),
//         backgroundColor: Colors.green,
//       ),
//     );
//   } else {
//     // لو فشل
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text("لا يوجد رقم هاتف"),
//         duration: Duration(seconds: 2),
//         backgroundColor: Colors.red,
//       ),
//     );
//   }
// }

  Future<void> makePhoneCall(BuildContext context, String number) async {
    final Uri telUri = Uri(scheme: 'tel', path: number);
    try {
      if (!await launchUrl(telUri)) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('تعذر إجراء المكالمة')));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(
        
        'خطأ: \$e')));
    }
  }
