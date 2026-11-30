import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';

class XTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final FormFieldValidator<String>? validate;
  final Function(String?)? onSaved;
  final Function()? onEditingComplete;
  final bool obSecure;
  final bool gestureDetector;

  final Widget? prefixIcon;
  final bool prefix;
  final Widget? suffixIcon;

  final bool suffix;
  final Function? suffixOnPressed;
  final TextInputType? keyboardType;
  final int maxDigit;
  final Function? onChanged;
  final TextInputAction? textInputAction;
  final Function? onTab;
  final FocusNode? focus;
  final TextAlign align;
  final String? initial;
  final String? text;
  final String? hintTextGestureDetector;

  final String? prefixText;
  final bool? enable;
  final bool? dateformatter;
  final double? vertical;
  final double? horizontal;
  final double? verticalContentPadding;
  final int? maxLines;
  final Color? fillColor;
  final Color? colorBorder;
  final Color? boarderColor;
  final Color? inputTextColor;
  final Color? suffixIconColor;

  const XTextFormField({
    super.key,
    // this.isPasswordVisible=false,
    this.gestureDetector = true,
    this.controller,
    this.colorBorder,
    this.label,
    this.hint,
    this.inputTextColor,
    this.obSecure = false,
    this.prefixIcon,
    this.prefix = false,
    this.suffixIcon,
    this.suffix = false,
    this.suffixOnPressed,
    this.validate,
    this.keyboardType,
    this.maxDigit = 100,
    this.onChanged,
    this.textInputAction,
    this.onTab,
    this.onSaved,
    this.onEditingComplete,
    this.focus,
    this.align = TextAlign.start,
    this.initial,
    this.enable,
    this.fillColor,
    this.boarderColor,
    this.maxLines,
    this.suffixIconColor,
    this.text,
    this.vertical,
    this.verticalContentPadding,
    this.horizontal,
    this.prefixText,
    this.dateformatter,
    this.hintTextGestureDetector,
  });

  @override
  State<XTextFormField> createState() => _XTextFormFieldState();
}

class _XTextFormFieldState extends State<XTextFormField> {
  DateTime? selectedDate;
  final TextEditingController _controller = TextEditingController();

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime(2000),
      keyboardType: TextInputType.text,

      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
        _controller.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: widget.vertical ?? 0,
        horizontal: widget.horizontal ?? 0,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 16, right: 10).w,
                child: Text(
                  widget.text ?? "text",
                  style: StyleTextManager.textStyle18w400Gray(context),
                ),
              ),
            ],
          ),

          widget.gestureDetector
              ? TextFormField(
                  maxLines: widget.maxLines ?? 1,
                  textAlignVertical: TextAlignVertical.center,
                  textAlign: widget.align,
                  focusNode: widget.focus,
                  enabled: widget.enable,
                  initialValue: widget.initial,
                  controller: widget.controller,
                  textInputAction:
                      widget.textInputAction ?? TextInputAction.next,
                  onChanged: widget.onChanged != null
                      ? (value) {
                          widget.onChanged!(value);
                        }
                      : null,
                  onEditingComplete: widget.onEditingComplete,
                  obscureText: widget.obSecure,
                  validator:
                      widget.validate ??
                      (value) {
                        if (value?.isEmpty ?? true) {
                          return "هذا الحقل مطلوب";
                        }
                        return null;
                      },
                  onSaved: widget.onSaved,
                  keyboardType: widget.keyboardType,

                  cursorColor: Theme.of(context).textSelectionTheme.cursorColor,
                  onTap: () {
                    widget.onTab != null ? widget.onTab!() : null;
                  },
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(widget.maxDigit),
                    if (widget.dateformatter == false) DateFormatter(),
                  ],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.4.sp,
                  ),
                  decoration: InputDecoration(
                    prefixText: widget.prefixText,
                    filled: true,
                    fillColor: widget.fillColor ?? Colors.white,
                    isDense: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        width: 1.w,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.r),
                      borderSide: BorderSide(
                        color:
                            widget.colorBorder ??
                            Theme.of(context).scaffoldBackgroundColor,
                        width: 1.w,
                      ),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: widget.verticalContentPadding!.w ?? 16.h,
                      horizontal: 16.h,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.r),
                      borderSide: BorderSide(
                        color:
                            widget.colorBorder ??
                            Theme.of(context).scaffoldBackgroundColor,
                        width: 1.w,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.r),
                      borderSide: BorderSide(color: Colors.red, width: 1.5.w),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.r),
                      borderSide: const BorderSide(color: Colors.red),
                    ),
                    suffixIconColor: widget.suffixIconColor ?? Colors.black,
                    focusColor: Colors.amber,
                    prefixIcon: widget.prefixIcon,
                    suffixIcon: widget.suffixIcon,
                    labelText: widget.label,

                    hintText: widget.hint,
                    hintStyle: StyleTextManager.textStyle16w400Gray(context),
                    labelStyle: StyleTextManager.textStyle16w400Gray(context),
                    floatingLabelStyle: StyleTextManager.textStyle18wBold,
                  ),
                )
              : GestureDetector(
                  onTap: _pickDate,
                  child: AbsorbPointer(
                    child: TextFormField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: widget.hintTextGestureDetector,
                        hintStyle: StyleTextManager.textStyle16w400Gray(
                          context,
                        ),
                        suffixIcon: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10).h,
                          child: SvgPicture.asset(ImageManager.dateIcon),
                        ),
                        filled: true,
                        fillColor: Theme.of(context).scaffoldBackgroundColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),

                          borderSide: BorderSide(
                            color: Theme.of(context).scaffoldBackgroundColor,
                            width: 1.w,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

class DateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text.replaceAll(
      RegExp(r'[^0-9]'),
      '',
    ); // إزالة أي أحرف غير رقمية
    String formattedText = '';

    for (int i = 0; i < text.length; i++) {
      formattedText += text[i];
      if ((i == 1 || i == 3) && i < text.length - 1) {
        formattedText += '/'; // إضافة `/` بعد اليوم والشهر
      }
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}
