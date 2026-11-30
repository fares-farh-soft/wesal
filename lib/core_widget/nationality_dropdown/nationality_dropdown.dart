import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';

class NationalityDropdown extends StatefulWidget {
  const NationalityDropdown({super.key});

  @override
  _NationalityDropdownState createState() => _NationalityDropdownState();
}

class _NationalityDropdownState extends State<NationalityDropdown> {
  final List<String> nationalities = [
    // 'مصري',
    TextManager.egyptian,
    TextManager.saudi,
    TextManager.syrian,
    TextManager.jordanian,
    TextManager.libyan,
    TextManager.yemeni,

    // 'سعودي',
    // 'سوري',
    // 'أردني',
    // 'ليبي',
    // 'يمني',
  ];

  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            TextManager.nationality,
            style: StyleTextManager.textStyle16w400Gray(context),
          ),
          const SizedBox(height: 16),
          DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              dropdownStyleData: DropdownStyleData(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Theme.of(context).scaffoldBackgroundColor,
                ),
              ),
              isExpanded: true,
              hint: Text(
                TextManager.chooseNationality,
                style: StyleTextManager.textStyle16w400Gray(context),
              ),
              items: nationalities
                  .map(
                    (item) => DropdownMenuItem<String>(
                      value: item,
                      child: Text(item),
                    ),
                  )
                  .toList(),
              value: selectedValue,
              onChanged: (value) {
                setState(() {
                  selectedValue = value;
                });
              },
              buttonStyleData: ButtonStyleData(
                height: 60,

                padding: EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey, width: 2.w),
                ),
              ),
              iconStyleData: IconStyleData(
                icon: SvgPicture.asset(ImageManager.listIcon, width: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
