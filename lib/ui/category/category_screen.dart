import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wallaper_app/common_widget/common_app_bar.dart';
import 'package:wallaper_app/ui/category/controller/category_screen_controller.dart';
import 'package:wallaper_app/utils/routes.dart';
import '../../common_widget/app_text.dart';
import '../../utils/string.dart';

class CategoryScreen extends GetView<CategoryScreenController> {
  CategoryScreen({super.key});

  final CategoryScreenController controller =
  Get.put(CategoryScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: CommonAppBar(
        onPressedBack: () {
          Get.back();
        },
        title: "Category",
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Expanded(
          child: GridView.builder(
            itemCount: controller.categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              final category = controller.categories[index];
              return GestureDetector(
                onTap: () {
                  Get.toNamed(Routes.categoryDetailsAllScreen);
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(category.image!),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: AppText(
                      text: category.title!,
                      fontFamily: Strings.Font_Family_Poppins,
                      style: AppTextStyle.poppinsRegular,
                      textSize: 12.0,
                      color: Colors.white,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
