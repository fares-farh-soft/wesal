import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 20.h, left: 16.w, right: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            textDirection: Localizations.localeOf(context).languageCode == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr,

            children: [
              Text(
                TextManager.aboutTitle,
                style: StyleTextManager.textStyle30w400Black(context),
              ),
              Text(
                textDirection:
                    Localizations.localeOf(context).languageCode == 'ar'
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                // "يوفر تطبيق نسك تجربة رقمية متكاملة للحجاج والمعتمرين من خلال خرائط تفاعلية دقيقة للأماكن المقدسة مثل مكة، منى، عرفات، ومزدلفة، مما يساعد على سهولة التنقل وتحديد المواقع. كما يضم دليلًا رقميًا شاملًا لمناسك الحج والعمرة بخطوات واضحة وإرشادات تفصيلية، إضافةً إلى تنبيهات فورية حول أوقات الصلاة، الأخبار المهمة، والتعليمات الصادرة من الجهات المختصة.يهدف التطبيق إلى تسهيل رحلة النسك وجعلها أكثر سلاسة وطمأنينة، مع توفير خدمات إضافية مثل الحجز والدفع الإلكتروني، ودعم الشركاء الاستراتيجيين لضمان استمرارية التطوير والنمو.",
                TextManager.aboutDescription,
                style: StyleTextManager.textStyle20w500Black1(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
