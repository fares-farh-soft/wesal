import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core_widget/align/align.dart';
import 'package:wesal_app/core_widget/elevated_button/elevated_button_custom.dart';
import 'package:wesal_app/view/auth/ui/auth_screen/auth_screen.dart';
import 'package:wesal_app/view/onboarding_ui/screen_for/screen_for.dart';
import 'package:wesal_app/view/onboarding_ui/screen_one/screen_one.dart';
import 'package:wesal_app/view/onboarding_ui/screen_three/screen_three.dart';
import 'package:wesal_app/view/onboarding_ui/screen_tow/screen_tow.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int currentPage = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: ColorManager.backgroundColorWhite,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            // XAlign(
            //   alignment: Alignment.topLeft,

            //   width: 0.1,
            //   height: 0.1,
            //   widget: Padding(
            //     padding: EdgeInsets.only(
            //       left: MediaQuery.of(context).size.width * 0.04.w,
            //       top: MediaQuery.of(context).size.height * 0.05.h,
            //     ),
            //     child: XTextButton(
            //       text: TextManager.skip,
            //       onPressed: () {
            //         Navigator.push(
            //           context,
            //           MaterialPageRoute(builder: (context) => AuthScreen()),
            //         );
            //       },
            //       fontSize: 18.sp,
            //     ),
            //   ),
            // ),
            PageView(
              controller: controller,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              children: [ScreenOne(), ScreenTow(), ScreenThree(), ScreenFor()],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (index) {
                    bool isActive = index == currentPage;
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      width: isActive ? 24 : 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: isActive ? Color(0xFFB6851D) : Color(0xFFE9D8B2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 15),
                XAlign(
                  alignment: Alignment.bottomCenter,

                  width: 0.1,
                  height: 0.1,
                  widget: Padding(
                    padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.width * 0.04.w,
                      right: MediaQuery.of(context).size.width * 0.04.w,
                      bottom: MediaQuery.of(context).size.height * 0.025.h,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: MediaQuery.of(context).size.height * 0.055.h,
                      child: XElevatedButton(
                        onPressed: () {
                          if (currentPage < 3) {
                            controller.nextPage(
                              duration: Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                          } else {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AuthScreen(),
                              ),
                            );
                          }
                        },

                        radius: 30,
                        text: currentPage == 3
                            ? TextManager.never
                            : TextManager.next,

                        textColor: ColorManager.colorWhite,
                        fontSize: MediaQuery.of(context).size.width * 0.04.w,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
