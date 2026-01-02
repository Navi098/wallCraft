import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import '../../utils/utils.dart' show Utils;
import 'controller/home_screen_controller.dart';
import '../../common_widget/main_app_bar.dart';
import '../../utils/string.dart';
import 'package:cached_network_image/cached_network_image.dart';

class HomeScreen extends GetView<HomeScreenController> {
  HomeScreen({super.key});

  final HomeScreenController controller = Get.put(HomeScreenController());

  @override
  Widget build(BuildContext context) {
    Utils.showStatusBarIconWhite();
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: const MainAppBar(),
        body: trendingTab(),
      ),
    );
  }

  Widget trendingTab() {
    return Obx(() {
      if (controller.getPhotosList.isEmpty && controller.isLoading) {
        return const Center(child: CircularProgressIndicator());
      }
      return MasonryGridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 9,
        crossAxisSpacing: 9,
        controller: controller.scrollController,
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemCount: controller.getPhotosList.length,
        itemBuilder: (context, index) {
          final photo = controller.getPhotosList[index];
          return  ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(
              imageUrl: photo.urls?.regular ?? "",
              fit: BoxFit.cover,
            ),
          );
        },
      );
    });
  }
}
//
// CachedNetworkImage(
// imageUrl: photo.urls?.regular ?? "",
// fit: BoxFit.cover,
// placeholder: (context, url) =>
// const Center(
// child:
// CircularProgressIndicator()),
// errorWidget: (context, url, error) =>
// const Icon(Icons.error),
// ),
  // Widget pageIndicatorWidget() {
  //   return Column(
  //     children: [
  //       SizedBox(
  //         height: 200.h,
  //         child: PageView.builder(
  //           controller: controller.pageController,
  //           itemCount: Strings.images.length,
  //           onPageChanged: controller.onPageChanged,
  //           itemBuilder: (context, index) {
  //             return Padding(
  //               padding: EdgeInsets.symmetric(horizontal: 16.w),
  //               child: ClipRRect(
  //                 borderRadius: BorderRadius.circular(20.r),
  //                 child: Image.asset(
  //                   Strings.images[index],
  //                   fit: BoxFit.cover,
  //                   width: double.infinity,
  //                 ),
  //               ),
  //             );
  //           },
  //         ),
  //       ),
  //       SizedBox(height: 16.h),
  //       SmoothPageIndicator(
  //         controller: controller.pageController,
  //         count: Strings.images.length,
  //         effect: ExpandingDotsEffect(
  //           expansionFactor: 3,
  //           dotHeight: 9.h,
  //           dotWidth: 9.h,
  //           spacing: 9.w,
  //           dotColor: Color(0xffE3E3E3),
  //           activeDotColor: Color(0xff989898),
  //           radius: 26.r,
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // Widget tabBarWidget() {
  //   return Container(
  //     height: 57,
  //     margin: const EdgeInsets.symmetric(horizontal: 16),
  //     padding: const EdgeInsets.all(4),
  //     decoration: BoxDecoration(
  //       color: Color(0xffE1F4FF),
  //       borderRadius: BorderRadius.circular(98),
  //     ),
  //     child: AnimatedBuilder(
  //       animation: controller.tabController,
  //       builder: (context, _) {
  //         return TabBar(
  //           controller: controller.tabController,
  //           indicator: BoxDecoration(
  //             gradient: const LinearGradient(
  //               colors: [
  //                 Color(0xff8E2DE2),
  //                 Color(0xff4A00E0),
  //               ],
  //             ),
  //             borderRadius: BorderRadius.circular(25),
  //           ),
  //           labelColor: Colors.white,
  //           unselectedLabelColor: Colors.black,
  //           dividerColor: Colors.transparent,
  //           indicatorSize: TabBarIndicatorSize.tab,
  //           tabs: [
  //             Tab(
  //               icon: Image.asset(
  //                 Assets.imageTrending,
  //                 height: 20,
  //                 width: 20,
  //                 color: controller.tabController.index == 0
  //                     ? Colors.white
  //                     : const Color(0xff8E2DE2),
  //               ),
  //               text: Strings.trending,
  //             ),
  //             Tab(
  //               icon: Image.asset(
  //                 Assets.imageRecent,
  //                 height: 20,
  //                 width: 20,
  //                 color: controller.tabController.index == 1
  //                     ? Colors.white
  //                     : const Color(0xff8E2DE2),
  //               ),
  //               text: Strings.recent,
  //             ),
  //             Tab(
  //               icon: Image.asset(
  //                 Assets.imageNew,
  //                 height: 20,
  //                 width: 20,
  //                 color: controller.tabController.index == 2
  //                     ? Colors.white
  //                     : const Color(0xff8E2DE2),
  //               ),
  //               text: Strings.newText,
  //             ),
  //           ],
  //         );
  //       },
  //     ),
  //   );
  // }
