import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wallaper_app/ui/main/controller/main_screen_controller.dart';
import 'package:wallaper_app/utils/utils.dart';
import 'package:wallaper_app/ui/home/home_screen.dart';
import 'package:wallaper_app/ui/category/category_screen.dart';
import 'package:wallaper_app/ui/favourite/favourite_screen.dart';
import 'package:wallaper_app/ui/setting/setting_screen.dart';

class MainScreen extends GetView<MainScreenController> {
  MainScreen({super.key});

  final screens = [
    HomeScreen(),
    CategoryScreen(),
    FavouriteScreen(),
    SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Obx(() => screens[controller.selectedIndex.value]),
          Positioned(
            bottom: 0.h,
            left: 16.w,
            right: 16.w,
            child: Utils.bottomNavigationBar(null),
          ),
        ],
      ),
    );
  }
}
