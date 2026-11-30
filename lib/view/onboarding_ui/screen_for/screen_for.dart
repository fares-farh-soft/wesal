import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core_widget/onboarding_widget/onboarding_widget.dart';

class ScreenFor extends StatelessWidget {
  const ScreenFor({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      alignmentImage: Alignment.topLeft,

      leftBody: MediaQuery.of(context).size.width * 0.001.w,
      rightBody: MediaQuery.of(context).size.width * 0.00006.w,
      textTitle: TextManager.constantCommunication,
      textBody: TextManager.sendDirectMessages,
      image: ImageManager.group4,
    );
  }
}
