import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core_widget/button_appbar/button_appbar.dart';
import 'package:wesal_app/core_widget/textbutton/textbutton.dart';
import 'package:wesal_app/view/friends/friends/friends.dart';
import 'package:wesal_app/view/friends/groups/groups.dart';
import 'package:wesal_app/view/add_friends/add_friends.dart';
import 'package:wesal_app/view/profile/profile.dart';

class FriendsPage extends StatefulWidget {
  const FriendsPage({super.key});

  @override
  State<FriendsPage> createState() => _HaramPageState();
}

bool isMakkahSelected = true;

class _HaramPageState extends State<FriendsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 25, left: 5).h.w,
            child: Row(
              children: [
                XTextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Profile()),
                    );
                  },
                  widget: CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage(ImageManager.profile_image),
                  ),
                ),
                Spacer(),
                ButtonAppbar(
                  isMakkahSelected: isMakkahSelected,
                  textTow: TextManager.friends,
                  textOne: TextManager.groups,
                  onTabChange: (bool selected) {
                    setState(() {
                      isMakkahSelected = selected;
                    });
                  },
                ),
                Spacer(),
                XTextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AddFriends()),
                    );
                  },
                  widget: CircleAvatar(
                    radius: 25.r,
                    backgroundColor: ColorManager.colorAppBargray,
                    child: Icon(
                      Icons.add_circle,
                      size: 25.sp,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
                // SizedBox(width: 10.w),
              ],
            ),
          ),

          isMakkahSelected ? Friends() : Groups(),
        ],
      ),
    );
  }
}
