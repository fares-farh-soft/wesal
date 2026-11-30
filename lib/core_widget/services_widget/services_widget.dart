// class ServicesWidgetCity extends StatefulWidget {
//   ServicesWidgetCity({super.key});

//   @override
//   State<ServicesWidgetCity> createState() => _list();
// }

// class _list extends State<ServicesWidgetCity> {
//   List<Map<String, String>> services = [
//     {'icon': ImageManager.services_page2, 'label': 'المطاعم'},
//     {'icon': ImageManager.services_page1, 'label': 'الزيارات'},
//     {'icon': ImageManager.services_page4, 'label': 'خدمات طبية'},
//     {'icon': ImageManager.services_page3, 'label': 'الولات'},
//     {'icon': ImageManager.services_page6, 'label': 'خدمات الحج'},
//     {'icon': ImageManager.services_page5, 'label': 'خدمات النقل'},
//     {'icon': ImageManager.services_page4, 'label': 'خدمات طبية'},
//     {'icon': ImageManager.services_page3, 'label': 'الولات'},
//     {'icon': ImageManager.services_page6, 'label': 'خدمات الحج'},
//     {'icon': ImageManager.services_page5, 'label': 'خدمات النقل'},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.all(16.0),
//       child: GridView.builder(
//         shrinkWrap: true,
//         physics: NeverScrollableScrollPhysics(),
//         itemCount: services.length,
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2, // عدد الأعمدة
//           crossAxisSpacing: 16,
//           mainAxisSpacing: 16,
//           childAspectRatio: 1, // توازن العرض والطول
//         ),
//         itemBuilder: (context, index) {
//           final service = services[index];

//           return Container(
//             decoration: BoxDecoration(
//               color: ColorManager.colorgrayField,
//               borderRadius: BorderRadius.circular(16),
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 SvgPicture.asset(
//                   service['icon']!,
//                   color: ColorManager.colorText,
//                   height: 48,
//                 ),
//                 SizedBox(height: 10),
//                 Text(
//                   service['label']!,
//                   style: StyleTextManager.textStyle20w500Black1,
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
