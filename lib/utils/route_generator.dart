import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wallaper_app/ui/category/category_detail_all_screen.dart';
import 'package:wallaper_app/ui/category/category_screen.dart';
import 'package:wallaper_app/ui/home/home_screen.dart';
import 'package:wallaper_app/ui/main/controller/main_screen_controller.dart';
import 'package:wallaper_app/ui/main/main_screen.dart';
import 'package:wallaper_app/ui/setting/setting_screen.dart';
import 'package:wallaper_app/utils/routes.dart';

import '../ui/favourite/favourite_screen.dart';

class RoutesGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {

      case Routes.mainScreen:
        return GetPageRoute(
          transition: Transition.rightToLeft,
          routeName: settings.name,
          page: () => MainScreen(),
          settings: settings,
          binding: BindingsBuilder(() {
            Get.lazyPut<MainScreenController>(
                  () => MainScreenController(),
            );
          }),
        );

      case Routes.homeScreen:
        return GetPageRoute(
          page: () => HomeScreen(),
          routeName: settings.name,
        );

      case Routes.categoryScreen:
        return GetPageRoute(
          page: () => CategoryScreen(),
          routeName: settings.name,
        );

      case Routes.favouriteScreen:
        return GetPageRoute(
          page: () => FavouriteScreen(),
          routeName: settings.name,
        );

      case Routes.settingScreen:
        return GetPageRoute(
          page: () => SettingScreen(),
          routeName: settings.name,
        );
      case Routes.categoryDetailsAllScreen:
        return GetPageRoute(
          page: () => CategoryDetailAllScreen(),
          routeName: settings.name,
        );

      default:
        return GetPageRoute(page: () => _errorRoute());
    }
  }

  static Widget _errorRoute() {
    return Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: const Center(
        child: Text('No Such screen found in route generator'),
      ),
    );
  }
}
