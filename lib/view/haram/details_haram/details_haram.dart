import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/button_align_custom/button_align_custom.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/bottom_navigation_bar.dart';

class DetailsHaram extends StatelessWidget {
  const DetailsHaram({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        // backgroundColor: Colors.white,
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16).w,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 25, top: 26),
                child: Row(
                  children: [
                    Text(
                      "احجز حملتك بسهولة",
                      style: StyleTextManager.textStyle30w400Black(context),
                    ),
                    Spacer(),
                    IconButton(
                      icon: SvgPicture.asset(ImageManager.backIcon, height: 24),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  ImageManager.mecca_image1,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 15),

              Text(
                "احجز حملتك بكل سهولة ويسر من خلال منصتنا المصممة لتوفير تجربة سلسة ومريحة للحجاج الكرام. نوفر لك مجموعة متنوعة من باقات الحج التي تلائم مختلف الاحتياجات والميزانيات، مع تفاصيل واضحة تشمل أماكن الإقامة، وسائل النقل، الخدمات المقدمة، والمرافق المتوفرة. كل ما عليك هو تصفح العروض، المقارنة بينها، ثم إتمام الحجز في دقائق عبر خطوات بسيطة وآمنة. كما نوفر فريق دعم متاح على مدار الساعة لمساعدتك والرد على استفساراتك، لتبدأ رحلتك الإيمانية وأنت مطمئن ومهيأ لأداء المناسك بكل راحة وثقة",

                style: StyleTextManager.textStyle18w400Gray(context),
              ),
              ButtonAlignCustom(
                text: TextManager.textContinue,
                bottomPadding: 0.02.h,
                TopPadding: 0.04.h,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeBottomNavBar()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
