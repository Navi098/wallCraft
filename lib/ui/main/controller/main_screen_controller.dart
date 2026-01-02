

import 'package:get/get.dart';

enum CurrentTab { home, category, favourite, setting }

class MainScreenController extends GetxController{


  var selectedIndex = 0.obs;
  var currentTab = CurrentTab.home.obs;


  void changeIndex(int index) {
    selectedIndex.value = index;
  }

}