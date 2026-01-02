
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:wallaper_app/common_widget/app_text.dart';
import 'package:wallaper_app/generated/assets.dart';
import 'package:wallaper_app/ui/main/controller/main_screen_controller.dart';
import 'package:wallaper_app/utils/string.dart' show Strings;

class Utils {

  static changeIndex(int index) {
    Get.find<MainScreenController>().selectedIndex.value = index;
  }

  static Widget bottomNavigationBar(String? isFrom){
    final controller = Get.find<MainScreenController>();
    return Obx(()=> Container(
      width: Get.width,
      margin: EdgeInsets.only(bottom: 12.h, left: 16.w, right: 16.w),
      padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
      decoration: BoxDecoration(
        color: Colors.white60,
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(color: Colors.white38.withOpacity(0.2), blurRadius: 20)
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          GestureDetector(
            onTap: (){
              controller.currentTab.value = CurrentTab.home;
              changeIndex(0);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
              decoration: controller.currentTab.value == CurrentTab.home
                  ? BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              )
                  : null,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                      Image(
                        image: const AssetImage(Assets.imageHomeIcon),
                        height: 24.h,
                        width: 24.w,
                        fit: BoxFit.contain,
                        color: controller.currentTab.value == CurrentTab.home
                            ? Colors.orange
                            : Colors.black,
                      ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: (){
              controller.currentTab.value = CurrentTab.category;
              changeIndex(1);
            },
            child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
              decoration: controller.currentTab.value == CurrentTab.category
                ? BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ):null,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                      Image(
                        image: AssetImage(Assets.imageCategoryIcon),
                        height: 24.h,
                        width: 24.w,
                        fit: BoxFit.contain,
                        color: controller.currentTab.value == CurrentTab.category
                            ? Colors.orange
                            : Colors.black,
                      ),
                ],
              )
            )
          ),
          GestureDetector(
            onTap: (){
              controller.currentTab.value = CurrentTab.favourite;
              changeIndex(2);
            },
            child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
                decoration: controller.currentTab.value == CurrentTab.favourite
                    ? BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ):null,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                      Image(image: AssetImage(Assets.imageFav),
                        height: 24.h,
                        width: 24.w,
                        fit: BoxFit.contain,
                        color: controller.currentTab.value == CurrentTab.favourite
                            ? Colors.orange
                            : Colors.black,
                      ),

                ],
              )
            )
          ),
          GestureDetector(
            onTap: (){
              controller.currentTab.value = CurrentTab.setting;
              changeIndex(3);
            },
            child:Container(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
              decoration: controller.currentTab.value == CurrentTab.setting
                  ? BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ):null,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                      Image(image: AssetImage(Assets.imageSetting),
                        height: 24.h,
                        width: 24.w,
                        fit: BoxFit.contain,
                        color: controller.currentTab.value == CurrentTab.setting
                            ? Colors.orange
                            : Colors.black,
                      ),
                ],
              )
            )
          )
        ],
      ),
    ),
    );
  }

  static Future<bool> hasNetwork() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.none) {
      // Utils.showSnackBar("Please check your internet connection");
      print("vfsvs");
      return false;
    } else {
      return true;
    }
  }


  static showStatusBarIconWhite() {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light.copyWith(
      statusBarIconBrightness: Brightness.light,
    ));
  }

  static showStatusBarIconBlack() {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ));
  }



}