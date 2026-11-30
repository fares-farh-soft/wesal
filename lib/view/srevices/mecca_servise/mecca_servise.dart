import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/view/srevices/details_services/services_screen.dart';

class ServicesMecca extends StatefulWidget {
  const ServicesMecca({super.key});

  @override
  State<ServicesMecca> createState() => _list();
}

class _list extends State<ServicesMecca> {
  List<Map<dynamic, dynamic>> services = [
    {
      'icon': ImageManager.services_page1,
      'label': TextManager.visits,
      'onF': ServicesMaccaScreen(),
    },
    {
      'icon': ImageManager.services_page2,
      'label': TextManager.restaurants,
      'onF': ServicesMaccaScreen(),
    },
    {
      'icon': ImageManager.services_page3,
      'label': TextManager.malls,

      'onF': ServicesMaccaScreen(),
    },
    {
      'icon': ImageManager.services_page4,
      'label': TextManager.medicalServices,

      'onF': ServicesMaccaScreen(),
    },
    {
      'icon': ImageManager.services_page5,
      'label': TextManager.transportationServices,
      'onF': ServicesMaccaScreen(),
    },

    {
      'icon': ImageManager.services_page6,
      'label': TextManager.hajjServices,
      'onF': ServicesMaccaScreen(),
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

              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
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
