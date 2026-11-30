import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/view/chat/chat.dart';

class Friends extends StatelessWidget {
  const Friends({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 35.h, left: 16.w, right: 16.w),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.w),
            decoration: BoxDecoration(
              color: Theme.of(context).textTheme.bodyLarge?.color is Color
                  ? ColorManager.colorBox
                  : ColorManager.colorgrayText(context),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Directionality(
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
                  hintText: TextManager.searchFriends,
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
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: Row(
              textDirection:
                  Localizations.localeOf(context).languageCode == 'ar'
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              children: [
                Text(
                  TextManager.allFriends,
                  style: StyleTextManager.textStyle24w500(context),
                ),
              ],
            ),
          ),
          ListView.builder(
            itemCount: 50,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => ChatItem(
              count: '3',
              title: 'عبد الله محمد',
              subtitle: 'السلام عليكم نرجو تأكيد...',
              // imageUrl: 'https://via.placeholder.com/150',
            ),
          ),
        ],
      ),
    );
  }
}

class ChatItem extends StatelessWidget {
  final String count;
  final String title;
  final String subtitle;
  // final String imageUrl;

  const ChatItem({
    super.key,
    this.count = "",
    required this.title,
    required this.subtitle,
    // required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Localizations.localeOf(context).languageCode == 'en'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Chat()),
          );
        },
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(vertical: 4.h),
          leading: count.isNotEmpty
              ? Container(
                  width: 24.w,
                  height: 24.h,
                  decoration: const BoxDecoration(
                    color: Colors.amber,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    count,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                )
              : null,
          title: Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
            // textDirection: TextDirection.rtl,
            textDirection: Localizations.localeOf(context).languageCode == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr,
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
            overflow: TextOverflow.ellipsis,
            // textDirection: TextDirection.rtl,
            textDirection: Localizations.localeOf(context).languageCode == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr,
          ),
          trailing: CircleAvatar(
            backgroundImage: AssetImage(ImageManager.profile_imageTow),
            radius: 30.r,
          ),
        ),
      ),
    );
  }
}
