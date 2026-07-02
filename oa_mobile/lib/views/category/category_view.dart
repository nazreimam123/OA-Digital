import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/home_controller.dart';
import '../widgets/category_card.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final hc = Get.find<HomeController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: Obx(() => GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: hc.categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 0.85,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemBuilder: (context, index) {
          return CategoryCard(category: hc.categories[index]);
        },
      )),
    );
  }
}
