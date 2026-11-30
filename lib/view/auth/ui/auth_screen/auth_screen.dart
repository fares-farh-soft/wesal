import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/font_manager/font_manager.dart';
import 'package:wesal_app/core_widget/align/align.dart';
import 'package:wesal_app/core_widget/elevated_button/elevated_button_custom.dart';
import 'package:wesal_app/view/auth/ui/login/login.dart';
import 'package:wesal_app/view/auth/ui/register/register_one.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resizeToAvoidBottomInset: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              ImageManager.frame,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          SafeArea(
            child: XAlign(
              alignment: Alignment.topCenter,
              width: 0.1,
              height: 0.1,
              widget: Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).size.height * 0.21,
                ),
                child: Text(
                  TextManager.appName,
                  
                  style: TextStyle(
                    fontFamily: FontsManager.Khodijah,
                    fontSize: 64.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          XAlign(
            alignment: Alignment.bottomCenter,
            width: 0.1,
            height: 0.1,
            widget: Padding(
              padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.width * 0.04.w,
                right: MediaQuery.of(context).size.width * 0.04.w,
                bottom: MediaQuery.of(context).size.height * 0.14.h,
              ),
              child: SizedBox(
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.055.h,
                child: XElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  },
                  radius: 30,
                  text: TextManager.login,
                  textColor: ColorManager.colorWhite,
                  fontSize: MediaQuery.of(context).size.width * 0.04.w,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          XAlign(
            alignment: Alignment.bottomCenter,
            width: 0.1,
            height: 0.1,
            widget: Padding(
              padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.width * 0.04.w,
                right: MediaQuery.of(context).size.width * 0.04.w,
                bottom: MediaQuery.of(context).size.height * 0.06.h,
              ),
              child: SizedBox(
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.055.h,
                child: XElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterOne()),
                    );
                  },
                  borderColor: ColorManager.colorButton,
                  backgroundColor: Colors.transparent,
                  radius: 30,
                  text: TextManager.register,
                  textColor: ColorManager.colorWhite,
                  fontSize: MediaQuery.of(context).size.width * 0.04.w,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
