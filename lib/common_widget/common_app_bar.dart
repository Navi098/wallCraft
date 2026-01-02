import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:get/get.dart';
import 'package:wallaper_app/generated/assets.dart';
import 'package:wallaper_app/utils/utils.dart';
import '../utils/string.dart' show Strings;
import 'app_text.dart' show AppTextStyle, AppText;

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onPressedBack;
  final String? title;
  final AppTextStyle? titleStyle;

  const CommonAppBar({
    super.key,
    this.onPressedBack,
    this.title,
    this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    Utils.showStatusBarIconWhite();
    return SafeArea(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: onPressedBack ??
                    () => Get.back(),
            child: Image(
                image: AssetImage(Assets.imageBack),
                height: 24.h,
                width: 24.w,
                color: Colors.white, // must be white for gradient to show
              ),
            ),
          Expanded(
            child: Center(
              child: AppText(
                  text: title ?? "",
                  textSize: 22.sp,
                  lineHeight: 1.2,
                  fontFamily: Strings.FONT_FAMILY_SF,
                  style: titleStyle ?? AppTextStyle.sf_semibold,
                  color: Colors.white, // must be white for gradient to show
                ),
              ),
            ),
          SizedBox(width: 24.w),
        ],
      ).paddingSymmetric(horizontal: 24.w),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(Platform.isAndroid ? 85.h : 55.h);
}
