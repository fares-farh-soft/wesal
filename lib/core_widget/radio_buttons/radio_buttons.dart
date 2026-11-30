import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/text_form_field/text_form_field_custom.dart';
import 'package:wesal_app/core_widget/textbutton/textbutton.dart';

enum DocumentType { passport, nationalId }

class DocumentInputWidget extends StatefulWidget {
  const DocumentInputWidget({super.key});

  @override
  _DocumentInputWidgetState createState() => _DocumentInputWidgetState();
}

class _DocumentInputWidgetState extends State<DocumentInputWidget> {
  DocumentType _selectedType = DocumentType.passport;
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // String label = _selectedType == DocumentType.passport
    //     ? TextManager.passportNumber
    //     : TextManager.iDNumber;
    // String hint = label;

    return Directionality(
      // textDirection: TextDirection.rtl,
      textDirection: Localizations.localeOf(context).languageCode == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 0, right: 0),
            child: Row(
              children: [
                Expanded(
                  child: XTextButton(
                    onPressed: () {
                      setState(() {
                        _selectedType = DocumentType.passport;
                        _controller.clear();
                      });
                    },
                    widget: Row(
                      children: [
                        SvgPicture.asset(
                          _selectedType == DocumentType.passport
                              ? ImageManager.check2Icon
                              : ImageManager.check1Icon,
                          width: 24,
                          height: 24,
                          color: _selectedType == DocumentType.passport
                              ? ColorManager.colorButton
                              : Colors.grey,
                        ),
                        SizedBox(width: 8),

                        Expanded(
                          child: Text(
                            TextManager.passportNumber,
                            style: StyleTextManager.textStyle16w400Gray(
                              context,
                            ).copyWith(color: ColorManager.colorText),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  child: XTextButton(
                    onPressed: () {
                      setState(() {
                        _selectedType = DocumentType.nationalId;
                        _controller.clear();
                      });
                    },
                    widget: Row(
                      children: [
                        SvgPicture.asset(
                          _selectedType == DocumentType.nationalId
                              ? ImageManager.check2Icon
                              : ImageManager.check1Icon,
                          width: 24,
                          height: 24,
                          color: _selectedType == DocumentType.nationalId
                              ? ColorManager.colorButton
                              : Colors.grey,
                        ),
                        SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            TextManager.iDNumber,
                            style: StyleTextManager.textStyle16w400Gray(
                              context,
                            ).copyWith(color: ColorManager.colorText),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12),
          XTextFormField(
            controller: _controller,
            maxDigit: 20,
            vertical: 12.w,
            fillColor: Theme.of(context).scaffoldBackgroundColor,
            colorBorder: ColorManager.colorgrayField,
            verticalContentPadding: 16.h,
            hint: _selectedType == DocumentType.passport
                ? TextManager.passportNumber
                : TextManager.iDNumber,
            text: _selectedType == DocumentType.passport
                ? TextManager.passportNumber
                : TextManager.iDNumber,
            keyboardType: TextInputType.text,
          ),
        ],
      ),
    );
  }
}
