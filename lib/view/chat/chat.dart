import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/phone_call_android_widget/phone_call_android_widget.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/button_align_custom/button_align_custom.dart';

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final TextEditingController _messageController = TextEditingController();
  final ValueNotifier<bool> _isTyping = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    _messageController.addListener(() {
      _isTyping.value = _messageController.text.trim().isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // مهم جدًا
      // backgroundColor: ColorManager.backgroundColorWhite,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: buildAppBar(context),
      body: SafeArea(child: _buildBody(context)),
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      leading: IconButton(
        icon: SvgPicture.asset(
          ImageManager.call_icon,
          color: Theme.of(context).textTheme.bodyLarge?.color is Color
              ? Theme.of(context).textTheme.bodyLarge!.color
              : ColorManager.colorgrayText(context),
        ),
        onPressed: () {
          makePhoneCall(context, '+201123456789');
        },
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.end, // Align to the right
        children: [
          IconButton(
            icon: SvgPicture.asset(
              ImageManager.mapIcon,
              width: 30.w,
              height: 30.h,
              color: Theme.of(context).textTheme.bodyLarge?.color is Color
                  ? Theme.of(context).textTheme.bodyLarge!.color
                  : ColorManager.colorgrayText(context),
            ),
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
                          Image.asset(ImageManager.fonMap, fit: BoxFit.cover),
                          const SizedBox(height: 20),
                          Text(
                            TextManager.shareLocation,
                            style: StyleTextManager.textStyle20w400Gray(
                              context,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: ButtonAlignCustom(
                                  backgroundColor:
                                      Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? ColorManager.colorDark
                                      : ColorManager.colorWhite,
                                  borderwidth: 1,
                                  bottomPadding: 0.01.h,
                                  TopPadding: 0.02.h,

                                  // onPressed: () {
                                  //   Navigator.of(context).pushAndRemoveUntil(
                                  //     MaterialPageRoute(builder: (context) => Home()),
                                  //     (Route<dynamic> route) => false,
                                  //   );
                                  // },
                                  textColor: ColorManager.colorText,
                                  text: TextManager.no,
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: ButtonAlignCustom(
                                  bottomPadding: 0.01.h,
                                  TopPadding: 0.02.h,

                                  // onPressed: () {
                                  //   Navigator.of(context).pushAndRemoveUntil(
                                  //     MaterialPageRoute(builder: (context) => Home()),
                                  //     (Route<dynamic> route) => false,
                                  //   );
                                  // },
                                  text: TextManager.yes,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
          Spacer(),
          Column(
            crossAxisAlignment:
                CrossAxisAlignment.end, // Align text to the right
            children: [
              Text(
                'فهد السلمي', // Arabic: Fahad Al-Salmi
                style: StyleTextManager.textStyle18w400Black(context),
                textDirection: TextDirection.rtl, // Right-to-left for Arabic
              ),
              Text(
                'متصل الان', // Arabic: Online now
                style: StyleTextManager.textStyle16w400Gray(
                  context,
                ).copyWith(fontSize: 14),
                textDirection: TextDirection.rtl,
              ),
            ],
          ),
          SizedBox(width: 10),
          CircleAvatar(
            backgroundImage: AssetImage(
              ImageManager.imageProfile,
            ), // Add your image here
            radius: 20,
          ),

          // IconButton(
          //   icon: SvgPicture.asset(
          //     ImageManager.back_Icon_l,
          //     color: Theme.of(context).textTheme.bodyLarge?.color is Color
          //         ? Theme.of(context).textTheme.bodyLarge!.color
          //         : ColorManager.colorgrayText(context),
          //   ),
          //   onPressed: () {
          //     Navigator.pop(context);
          //   },
          // ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.yellow[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'اليوم', // Arabic: Today
              style: TextStyle(color: Colors.brown[800]),
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            children: [
              // Receiver Message (Right aligned)
              Align(
                alignment: Alignment.centerRight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.only(
                        bottom: 5,
                        left: MediaQuery.of(context).size.width * 0.2,
                      ), // Adjust margin
                      decoration: BoxDecoration(
                        color: Colors.yellow[100],
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                          bottomLeft: Radius.circular(15),
                        ),
                      ),
                      child: Text(
                        'مرحبا', // Arabic: Hello
                        style: TextStyle(color: Colors.black),
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Text(
                        '09:33 AM',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10),

              // Sender Message (Left aligned with profile pic)
              Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage(
                        // 'assets/sender_profile.png',
                        ImageManager.imageProfile,
                      ), // Add sender's profile pic
                      radius: 15,
                    ),
                    SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          margin: EdgeInsets.only(
                            bottom: 5,
                            right: MediaQuery.of(context).size.width * 0.2,
                          ), // Adjust margin
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15),
                              bottomRight: Radius.circular(15),
                            ),
                            border: Border.all(color: Colors.grey[300]!),
                          ),
                          child: Text(
                            'مرحبا', // Arabic: Hello
                            style: TextStyle(color: Colors.black),
                            textDirection: TextDirection.rtl,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Text(
                            '09:37 AM',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10),

              // Audio Message (Right aligned)
              Align(
                alignment: Alignment.centerRight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      margin: EdgeInsets.only(
                        bottom: 5,
                        left: MediaQuery.of(context).size.width * 0.2,
                      ), // Adjust margin
                      decoration: BoxDecoration(
                        color: ColorManager.colorText,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                          bottomLeft: Radius.circular(15),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.play_arrow, color: Colors.white),
                          SizedBox(width: 8),
                          // Placeholder for waveform (can be a custom painter or a simple container)
                          Container(
                            width: 80,
                            height: 20,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: CustomPaint(
                              painter:
                                  WaveformPainter(), // Implement this for actual waveform
                            ),
                          ),
                          SizedBox(width: 8),
                          Text('00:16', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Text(
                        '09:38 AM',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: 14.h,
          right: 8.w,
          left: 8.w,
          top: 18.h,
        ),
        child: Row(
          children: [
            SizedBox(width: 8),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  // color: Colors.grey[200],
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: ColorManager.colorAppBargray,
                    width: 1,
                  ),
                ),
                child: TextField(
                  controller: _messageController,
                  textAlign: TextAlign.right,
                  // style: TextStyle(color: Colors.amber),
                  decoration: InputDecoration(
                    hintText: 'اكتب رسالتك',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                  ),
                  textDirection: TextDirection.rtl,
                ),
              ),
            ),
            SizedBox(width: 10.w),
            ValueListenableBuilder<bool>(
              valueListenable: _isTyping,
              builder: (context, isTyping, _) {
                return isTyping
                    ? GestureDetector(
                        onTap: () {
                          _messageController.clear();
                          _isTyping.value = false;
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.orange[600],
                            shape: BoxShape.circle,
                          ),
                          padding: EdgeInsets.all(12),
                          child: Icon(
                            Icons.send,
                            color: ColorManager.colorWhite,
                          ),
                        ),
                      )
                    : Row(
                        children: [
                          GestureDetector(
                            onTap: () {},
                            child: SvgPicture.asset(
                              ImageManager.mic,
                              width: 22.w,
                              height: 26.h,
                              color:
                                  Theme.of(context).textTheme.bodyLarge?.color
                                      is Color
                                  ? Theme.of(context).textTheme.bodyLarge!.color
                                  : ColorManager.colorgrayText(context),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          GestureDetector(
                            onTap: () {},
                            child: SvgPicture.asset(
                              ImageManager.camera,
                              width: 22.w,
                              height: 22.h,
                              color:
                                  Theme.of(context).textTheme.bodyLarge?.color
                                      is Color
                                  ? Theme.of(context).textTheme.bodyLarge!.color
                                  : ColorManager.colorgrayText(context),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          GestureDetector(
                            onTap: () {},

                            child: SvgPicture.asset(
                              ImageManager.attach_file,
                              width: 22.w,
                              height: 22.h,
                              color:
                                  Theme.of(context).textTheme.bodyLarge?.color
                                      is Color
                                  ? Theme.of(context).textTheme.bodyLarge!.color
                                  : ColorManager.colorgrayText(context),
                            ),
                          ),
                          SizedBox(width: 6.w),
                        ],
                      );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class WaveformPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    // Draw some sample lines to simulate a waveform
    double startX = 0;
    double endX = size.width;
    double centerY = size.height / 2;

    for (int i = 0; i < 20; i++) {
      double x = startX + (i * (endX / 20));
      double height =
          (i % 2 == 0 ? 5.0 : 10.0) +
          (i % 3 == 0 ? 3.0 : 0.0); // Simple variation
      canvas.drawLine(
        Offset(x, centerY - height),
        Offset(x, centerY + height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
