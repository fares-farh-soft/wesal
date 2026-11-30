import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/button_align_custom/button_align_custom.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/bottom_navigation_bar.dart';

class HotelInfoCard extends StatelessWidget {
  const HotelInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.white,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 30, top: 18),
                  child: Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      Text(
                        TextManager.payment,
                        style: StyleTextManager.textStyle30w400Black(context),
                      ),
                      Spacer(),
                      IconButton(
                        icon: SvgPicture.asset(
                          ImageManager.backIcon,
                          height: 20,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          TextManager.hotelFairmont,

                          style: StyleTextManager.textStyle20w500Black1Bold(
                            context,
                          ),
                        ),
                        SizedBox(height: 4.w),

                        Row(
                          textDirection: TextDirection.rtl,
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 18,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              TextManager.nearHaram,
                              style: StyleTextManager.textStyle16w400Gray(
                                context,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(width: 16.w),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: Image.asset(
                        ImageManager.rectangle_image,
                        width: 90.w,
                        height: 90.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 24.h),

                // العنوان: الوصف
                Text(
                  TextManager.description,
                  style: StyleTextManager.textStyle16w400Gray(context),
                  textDirection: TextDirection.rtl,
                ),
                SizedBox(height: 16.h),

                // بيانات الغرف
                Column(
                  children: [
                    _buildHotelInfoItem(
                      title: TextManager.bedrooms,
                      value: "3",
                    ),
                    Divider(thickness: .8),
                    _buildHotelInfoItem(title: TextManager.rooms, value: "3"),
                    Divider(thickness: .8),
                    _buildHotelInfoItem(
                      title: TextManager.bathrooms,
                      value: "5",
                    ),
                    Divider(thickness: .8),
                    _buildHotelInfoItem(title: TextManager.pools, value: "3"),
                    Divider(thickness: .8),
                  ],
                ),

                SizedBox(height: 24.h),

                // التواريخ
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildDateColumn(
                      date: TextManager.dateExample,
                      label: TextManager.today,
                    ),
                    // VerticalDivider(
                    //   color: Colors.black, // اللون
                    //   thickness: 3, // سُمك الخط
                    //   width: 10, // المسافة حوالين الخط
                    // ),
                    _buildDateColumn(
                      date: TextManager.dateExample,
                      label: TextManager.today,
                    ),
                  ],
                ),

                SizedBox(height: 24.h),

                // أنواع الغرف
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildRoomType(
                      label: TextManager.roomType,
                      value: TextManager.single,
                    ),
                    _buildRoomType(
                      label: TextManager.roomType,
                      value: TextManager.double,
                    ),
                  ],
                ),

                Spacer(),

                // السعر
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    vertical: 20.h,
                    horizontal: 16.w,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? ColorManager.colorDark
                        : ColorManager.colorDetails,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            TextManager.currency,
                            style: StyleTextManager.textStyle19w500(context),
                          ),
                          SizedBox(width: 6.h),

                          Text(
                            "900",
                            style: StyleTextManager.textStyle19w500(context),
                          ),
                        ],
                      ),
                      Text(
                        TextManager.thePrice,
                        style: StyleTextManager.textStyle18w400Black(context),
                      ),
                    ],
                  ),
                ),
                ButtonAlignCustom(
                  text: TextManager.textContinue,
                  bottomPadding: 0.02.h,
                  TopPadding: 0.04.h,
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Dialog(
                          backgroundColor:
                              Theme.of(context).brightness == Brightness.dark
                              ? ColorManager.colorDark
                              : ColorManager.colorWhite,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24).r,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(26).w,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  ImageManager.fon,
                                  fit: BoxFit.cover,
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  TextManager.bookedSuccessfully,
                                  style: StyleTextManager.textStyle20w400Gray(
                                    context,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 20),
                                ButtonAlignCustom(
                                  bottomPadding: 0.01.h,
                                  TopPadding: 0.02.h,

                                  onPressed: () {
                                    Navigator.of(context).pushAndRemoveUntil(
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            HomeBottomNavBar(),
                                      ),
                                      (Route<dynamic> route) => false,
                                    );
                                  },
                                  text: TextManager.homePage,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _buildHotelInfoItem extends StatelessWidget {
  String title;
  String value;

  _buildHotelInfoItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(value, style: StyleTextManager.textStyle16w400Gray(context)),
          Text(title, style: StyleTextManager.textStyle16w400Gray(context)),
        ],
      ),
    );
  }
}

class _buildRoomType extends StatelessWidget {
  final String label;
  final String value;
  const _buildRoomType({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: StyleTextManager.textStyle16w400Gray(context)),
        SizedBox(height: 6.h),
        Text(value, style: StyleTextManager.textStyle16w400Gray(context)),
      ],
    );
  }
}

class _buildDateColumn extends StatelessWidget {
  final String label;
  final String date;
  const _buildDateColumn({required this.label, required this.date});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: StyleTextManager.textStyle16w400Gray(context)),
        SizedBox(height: 8.h),
        CircleAvatar(
          backgroundColor: const Color.fromARGB(255, 255, 255, 255),
          radius: 10.r,
          child: Container(
            width: 6.w,
            height: 6.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.brown,
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Text(date, style: StyleTextManager.textStyle16w400Gray(context)),
      ],
    );
  }
}
