import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/view/srevices/details_services/details_services.dart';

class ServicesMaccaScreen extends StatelessWidget {
  const ServicesMaccaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        // backgroundColor: Colors.white,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16).w,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 30, top: 26),
                child: Row(
                  children: [
                    Text(
                      "خدمات الحج",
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

                  // ضع هنا صورة الكعبة
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "خدمات شاملة للحج",
                style: StyleTextManager.textStyle18w400Gray(context),
              ),
              const SizedBox(height: 16),
              buildServiceItem(
                context,
                title: "احجز حملتك بسهولة",
                description:
                    "احجز مكانك بسهولة مع أفضل حملات الحج الموثوقة والمعتمدة من وزارة الحج...",
                imagePath: ImageManager.mecca_saudi_image2,
              ),

              buildServiceItem(
                context,
                title: "خدمة الإرشاد والتوجيه الديني",
                description:
                    "رفقة دينية موثوقة ترافقك في رحلتك لتؤدي مناسك الحج على أكمل وجه...",
                imagePath: ImageManager.mecca_saudi_image2,
              ),

              buildServiceItem(
                context,
                title: "تنظيم النقل بين المشاعر",
                description:
                    "نوفر حافلات مكيفة ومجهزة لضمان راحة تنقلك بين منى، مزدلفة، وعرفات...",
                imagePath: ImageManager.mecca_saudi_image3,
              ),
              buildServiceItem(
                context,
                title: "تنظيم النقل بين المشاعر",
                description:
                    "نوفر حافلات مكيفة ومجهزة لضمان راحة تنقلك بين منى، مزدلفة، وعرفات...",
                imagePath: ImageManager.mecca_saudi_image3,
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildServiceItem(
    BuildContext context, {
    required String title,
    required String description,
    required String imagePath,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailsServices()),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(12),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imagePath,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: const Icon(Icons.chevron_left),
          // onTap: () {},
        ),
      ),
    );
  }
}
