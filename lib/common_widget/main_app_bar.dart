import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:wallaper_app/common_widget/app_text.dart';
import 'package:wallaper_app/common_widget/search_appTextField.dart';
import 'package:wallaper_app/generated/assets.dart';
import 'package:wallaper_app/utils/app_color.dart';
import 'package:wallaper_app/utils/string.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onPressedNotification;

  const MainAppBar({
    super.key,
    this.onPressedNotification,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(left:15, right: 15, top: 20,bottom: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(
              text: "WallCraft",
              style: AppTextStyle.poppinsBold,
              fontFamily: Strings.Font_Family_Poppins,
              textSize: 23.0,
              fontStyle: FontStyle.italic,
              color: Colors.white,
            ),
            GestureDetector(
              onTap: onPressedNotification,
              child: Image.asset(
                Assets.imageCrown,
                width: 30.w,
                height: 30.h,
                color: Colors.white, // IMPORTANT
              ),
            ),
          ],
        )
      ),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(Platform.isAndroid ? 85.h : 55.h);
}
