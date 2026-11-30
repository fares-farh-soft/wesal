import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/view/haram/details_haram/services_haram.dart';

class MeccaHaram extends StatefulWidget {
  const MeccaHaram({super.key});

  @override
  State<MeccaHaram> createState() => _list();
}

class _list extends State<MeccaHaram> {
  List<Map<dynamic, dynamic>> services = [
    {
      'icon': ImageManager.zamzam_icon,
      'label': TextManager.zamzam,
      'onF': ServicesHaram(),
    },
    {
      'icon': ImageManager.mapIcon,
      'label': TextManager.hotelAddress,
      'onF': ServicesHaram(),
    },
    {
      'icon': ImageManager.carIcon,
      'label': TextManager.mobileCars,
      'onF': ServicesHaram(),
    },
    {
      'icon': ImageManager.quran_icon,
      'label': TextManager.theQurans,
      'onF': ServicesHaram(),
    },

    {
      'icon': ImageManager.guidanceOfficeIcon,
      'label': TextManager.guidanceOffice,
      'onF': ServicesHaram(),
    },

    {
      'icon': ImageManager.services_page4,
      'label': TextManager.medicalServices,

      'onF': ServicesHaram(),
    },
    {
      'icon': ImageManager.safa_marwa_icon,
      'label': TextManager.safaAndMarwa,
      'onF': ServicesHaram(),
    },

    {
      'icon': ImageManager.doorsIcon,
      'label': TextManager.theDoors,

      'onF': ServicesHaram(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: services.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // عدد الأعمدة
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        childAspectRatio: 1.3, // توازن العرض والطول
      ),
      itemBuilder: (context, index) {
        final service = services[index];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => service['onF']!),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).textTheme.bodyLarge?.color is Color
                  ? ColorManager.colorBox
                  : ColorManager.colorgrayText(context),

              //
              // ColorManager.colorgrayField,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              
              children: [
                SvgPicture.asset(
                  service['icon']!,
                  color: ColorManager.colorText,
                  height: 48,
                ),
                SizedBox(height: 10),
                Text(
                  textAlign: TextAlign.center,
                  service['label']!,
                  style: StyleTextManager.textStyle20w500Black1(context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
