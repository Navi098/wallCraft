import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show TextInputFormatter;
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import '../utils/string.dart' show Strings;

class SearchAppTextField extends StatelessWidget {

  final String? title;
  final String? label;
  final String? hint;
  final String? obscuringCharacter;
  final int? lines;
  final TextEditingController? controller;
  final TextInputType? inputType;
  final Widget? suffix;
  final Widget? prefixIcon;
  final double? vPadding;
  final EdgeInsetsGeometry? hPadding;
  final bool enabled;
  final Color? fillColor;
  final Color? borderSideColor;
  final Color? hintTextColor;
  final Color? backGroundColor;
  final Color? bordarColor;
  final double? sizedBoxWidth;
  final double? borderWidth;
  final FocusNode? focusNode;
  final String? fontFamily;
  final EdgeInsets? onlyPadding;
  final bool? showError;
  final VoidCallback? onClickSuffix;
  final FormFieldValidator<String>? validator;
  final List<TextInputFormatter>? inputFormatters;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final TextStyle? customText;

  const SearchAppTextField({
    this.title,
    this.label,
    this.hint,
    this.obscuringCharacter,
    this.lines,
    this.controller,
    this.inputType,
    this.suffix,
    this.prefixIcon,
    this.vPadding,
    this.hPadding,
    this.enabled = true,
    this.fillColor,
    this.borderSideColor,
    this.hintTextColor,
    this.backGroundColor,
    this.bordarColor,
    this.borderWidth,
    this.focusNode,
    this.onClickSuffix,
    this.fontFamily,
    this.sizedBoxWidth,
    this.showError,
    this.onlyPadding,
    this.validator,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.customText,
    super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: onlyPadding ?? EdgeInsets.symmetric(horizontal: 10),
    child: Container(
      height: 43.h,
      decoration: BoxDecoration(
        color: backGroundColor ??  Colors.white,
        border: showError == true
            ? Border.all(
          width: borderWidth ?? 1.5.w,
          color: Colors.red,
        )
            : Border.all(
          width: borderWidth ?? 1.2.w,
          color: bordarColor ?? Colors.grey,
        ),
        borderRadius: BorderRadius.circular(98.r),
      ),
      child: TextFormField(
        textAlign: TextAlign.left,
        autofocus: false,
        obscuringCharacter:  obscuringCharacter ?? "*",
        cursorHeight: 20.h,
        enabled: enabled,
        controller: controller,
        validator: validator,
        focusNode: focusNode,
        maxLines: lines ?? 1,
        cursorColor: Colors.black,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        onFieldSubmitted: onSubmitted,
        decoration: InputDecoration(
          contentPadding: hPadding ??
              (lines == null || lines == 1
                  ? EdgeInsets.symmetric(
                  horizontal: 20, vertical: vPadding ?? 20)
                  : const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 30)),
          hintText: hint,
          labelStyle: TextStyle(
              color: Colors.grey,
              fontSize: 16,
              fontStyle: FontStyle.normal,
              fontFamily: fontFamily ?? Strings.Font_Family_Poppins,
              fontWeight: FontWeight.w300),
          hintStyle: TextStyle(
            color: hintTextColor ?? Color(0xffB6B6B6),
            fontSize: 14,
            fontWeight: FontWeight.w400,
            fontFamily: fontFamily ?? Strings.Font_Family_Poppins,
          ),
          fillColor: fillColor ?? Colors.white,
          prefixIcon: prefixIcon,
          prefixIconColor: Colors.black,
          prefixIconConstraints:
          BoxConstraints(maxWidth: 50.w, minWidth: 50.w),
          suffixIcon: suffix == null
              ? null
              : GestureDetector(
            onTap: onClickSuffix,
            child: Center(
              widthFactor: 1.0,
              heightFactor: 1.0,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                    minWidth: 28, minHeight: 28),
                child: IconTheme.merge(
                  data: const IconThemeData(
                    color: Color(0xff334A8C),
                    size: 28,
                  ),
                  child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      child: suffix!),
                ),
              ),
            ),
          ),
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          errorMaxLines: 2,
          errorStyle: const TextStyle(
              color: Colors.red,
              fontSize: 14,
              fontWeight: FontWeight.w400),
          enabledBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
        ),
        style: customText ??
            TextStyle(
                color: hintTextColor ?? Colors.black.withOpacity(0.7),
                fontSize: 16,
                fontFamily: fontFamily ?? Strings.Font_Family_Poppins,
                fontWeight: FontWeight.w300),
      ),
    ),

    );
  }
}
