import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wallaper_app/data/api_provider/home_screen_provider.dart';
import 'package:wallaper_app/data/model/category_model.dart';
import 'package:wallaper_app/utils/utils.dart';

import '../../../data/model/unsplash_photo_model.dart';
import '../../../data/shared/page_response.dart' show PageResponse;

class HomeScreenController extends GetxController
    with GetSingleTickerProviderStateMixin {

  // late TabController tabController;
  final PageController pageController = PageController();
  RxList<UnsplashPhotoModel> getPhotosList = RxList();
  var currentIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    getPhotos();
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        getPhotos(loadMore: true);
      }
    });
    // tabController = TabController(
    //   length: 3,
    //   vsync: this,
    // );

  }


  final ScrollController scrollController = ScrollController();

  @override
  void onClose() {
    // tabController.dispose();
    pageController.dispose();
    super.onClose();
  }

  void onPageChanged(int index) {
    currentIndex.value = index;
  }

  int page = 1;
  bool isLoadingMore = false;
  bool isLoading = false;



  Future getPhotos({bool loadMore = false}) async {
    if (isLoading) return;

    // ⛔ STOP after 1000
    if (getPhotosList.length >= 1000) return;

    isLoading = true;
    isLoadingMore = loadMore;

    final response = await HomeScreenProvider()
        .getPhotos(page: page, perPage: 30);

    if (response.items != null &&
        response.items!.isNotEmpty) {
      getPhotosList.addAll(
          response.items as List<UnsplashPhotoModel>);
      page++; // 🔑 next page
    }

    isLoading = false;
    isLoadingMore = false;
  }


  final categories = <CategoryModel>[
    CategoryModel(
      id: 'abstract',
      title: 'Abstract',
      image: "assets/images/ic_group.png",
    ),
    CategoryModel(
      id: 'gaming',
      title: 'Gaming',
      image: "assets/images/ic_group.png",
    ),
    CategoryModel(
      id: 'music',
      title: 'Music',
      image: "assets/images/ic_group.png",
    ),
    CategoryModel(
      id: 'girl',
      title: 'Girl',
      image: "assets/images/ic_group.png",
    ),
  ];
}
