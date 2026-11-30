import 'package:flutter/material.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core_widget/onboarding_widget/onboarding_widget.dart';

class ScreenOne extends StatelessWidget {
  const ScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      textTitle: TextManager.welcomeToWesal,
      textBody: TextManager.wasalDesigned,
      image: ImageManager.group1,
    );
  }
}
