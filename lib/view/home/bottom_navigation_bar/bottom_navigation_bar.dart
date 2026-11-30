import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/view/home_screen/map/map_home.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/haram_page/haram_page.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/hotels_page/hotels_page.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/friends_page/friends_page.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/services_page/services_page.dart';

class HomeBottomNavBar extends StatefulWidget {
  const HomeBottomNavBar({super.key});

  @override
  _BottomNavExampleState createState() => _BottomNavExampleState();
}

class _BottomNavExampleState extends State<HomeBottomNavBar> {
  int _currentIndex = 0;

  // final List<Widget> pages = [
  //   FriendsPage(),
  //   HotelsPage(),
  //   HaramPage(),
  //   ServicesPage(),
  //   Mapg(),
  // ];

  final Map<int, Widget> _builtPages = {};

  Widget pages(int index) {
    if (_builtPages.containsKey(index)) {
      return _builtPages[index]!;
    }
    late Widget page;
    switch (index) {
      case 0:
        page = DistanceMapPage();
        break;
      case 1:
        page = ServicesPage();
        break;
      case 2:
        page = HaramPage();
        break;
      case 3:
        page = HotelsPage();
        break;
      case 4:
        page = FriendsPage();
        break;
    }
    _builtPages[index] = page;
    return page;
  }

  final List<String> icons = [
    // ImageManager.home_icone5,
    // ImageManager.home_icone4,
    // ImageManager.home_icone3,
    // ImageManager.home_icone2,
    // ImageManager.home_icone1,
    ImageManager.home_icone1,
    ImageManager.home_icone2,
    ImageManager.home_icone3,
    ImageManager.home_icone4,
    ImageManager.home_icone5,
  ];
  @override
  Widget build(BuildContext context) {
    final labels = [
      // TextManager.friends,
      // TextManager.hotels,
      // TextManager.haram,
      // TextManager.services,
      // TextManager.home,
      TextManager.home,
      TextManager.services,
      TextManager.haram,
      TextManager.hotels,
      TextManager.friends,
    ];
    return Scaffold(
      // backgroundColor: ColorManager.backgroundColorWhite,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: pages(_currentIndex),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 9,
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 18.h,
        unselectedFontSize: 14.sp,
        selectedItemColor: ColorManager.colorButton,
        unselectedItemColor: Theme.of(context).brightness == Brightness.dark
            ? Colors.white
            : ColorManager.colorTextBlack1,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: List.generate(5, (index) {
          return BottomNavigationBarItem(
            icon: SvgPicture.asset(
              icons[index],
              color: _currentIndex == index
                  ? ColorManager.colorButton
                  : Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : ColorManager.colorTextBlack1,
              height: 26,
            ),
            label: labels[index],
          );
        }),
      ),
    );
  }
}
