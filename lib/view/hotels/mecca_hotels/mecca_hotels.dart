import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/view/hotels/details_hotel/hotel_details_page.dart';

class MeccaHotels extends StatefulWidget {
  const MeccaHotels({super.key});

  @override
  State<MeccaHotels> createState() => _MeccaHotelsState();
}

class _MeccaHotelsState extends State<MeccaHotels> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Localizations.localeOf(context).languageCode == 'en'
          ? TextDirection.rtl
          : TextDirection.ltr,

      child: Padding(
        padding: EdgeInsets.only(top: 35.h, left: 16.w, right: 16.w),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
              decoration: BoxDecoration(
                color: Theme.of(context).textTheme.bodyLarge?.color is Color
                    ? ColorManager.colorBox
                    : ColorManager.colorgrayText(context),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Directionality(
                // textDirection: TextDirection.rtl,
                textDirection:
                    Localizations.localeOf(context).languageCode == 'ar'
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: TextField(
                  cursorColor:
                      Theme.of(context).textTheme.bodyLarge?.color is Color
                      ? Theme.of(context).textTheme.bodyLarge!.color
                      : ColorManager.colorgrayText(context),
                  decoration: InputDecoration(
                    hintText: TextManager.searchForHotels,
                    hintStyle: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 16.sp,
                    ),
                    border: InputBorder.none,
                    icon: SvgPicture.asset(ImageManager.search),
                  ),
                ),
              ),
            ),
            SizedBox(height: 26),
            ListView.builder(
              itemCount: 20,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),

              itemBuilder: (context, index) => Column(
                children: [
                  HotelCard(
                    imageUrl: ImageManager.rectangle2,
                    name: TextManager.hotelFairmont,

                    location: TextManager.hotelLocation,
                    price: TextManager.hotelPrice,
                  ),

                  Divider(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HotelCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String location;
  final String price;

  const HotelCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.location,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HotelDetailsPage()),
        );
      },
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                icon: SvgPicture.asset(ImageManager.saveIcon, height: 26),
                onPressed: () {},
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,

                  children: [
                    Text(
                      name,
                      style: StyleTextManager.textStyle20w500Black1Bold(
                        context,
                      ).copyWith(fontSize: 18.sp, fontWeight: FontWeight.w400),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          location,
                          style: StyleTextManager.textStyle16w400Gray(context)
                              .copyWith(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.location_on_outlined,
                          size: 18,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      // textDirection: TextDirection.rtl,
                      children: [
                        Text(
                          price,
                          style: StyleTextManager.textStyle20w500Black1Bold(
                            context,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          TextManager.pricePerNight,
                          style:
                              StyleTextManager.textStyle20w500Black1Bold(
                                context,
                              ).copyWith(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  imageUrl,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
