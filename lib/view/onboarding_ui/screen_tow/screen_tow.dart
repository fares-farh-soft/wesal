import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core_widget/onboarding_widget/onboarding_widget.dart';

class ScreenTow extends StatelessWidget {
  const ScreenTow({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      alignmentImage: Alignment.topLeft,
      // rightTitle: MediaQuery.of(context).size.width * 0.06.w,
      leftBody: MediaQuery.of(context).size.width * 0.001.w,
      rightBody: MediaQuery.of(context).size.width * 0.00006.w,
      textTitle: TextManager.communicateEasily,
      textBody: TextManager.trackYourFriends,
      image: ImageManager.group2,
    );
  }
}
