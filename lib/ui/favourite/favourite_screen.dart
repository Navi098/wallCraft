import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wallaper_app/utils/utils.dart';
import '../../common_widget/common_app_bar.dart' show CommonAppBar;

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  @override
  Widget build(BuildContext context) {
    Utils.showStatusBarIconWhite();
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: CommonAppBar(
        title: "Favorites",
        onPressedBack: () {
          Get.back();
        },
      ),
    );
  }
}
