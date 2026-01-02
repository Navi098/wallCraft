import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:wallaper_app/common_widget/common_app_bar.dart';
import 'package:wallaper_app/ui/category/controller/category_detail_controller.dart';

class CategoryDetailAllScreen extends GetView<CategoryDetailController> {
  CategoryDetailAllScreen({super.key});

  final controller = Get.put(CategoryDetailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: "Abstract",
        onPressedBack: () {
          Get.back();
        },
      ),
      body: Column(
        children: [
          Expanded( // ✅ FIX
            child: categoryDetailsList(),
          ),
        ],
      ),
    );
  }

  Widget categoryDetailsList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: MasonryGridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        itemCount: controller.trendingImages.length,
        itemBuilder: (context, index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              controller.trendingImages[index],
              fit: BoxFit.cover,
            ),
          );
        },
      ),
    );
  }
}

