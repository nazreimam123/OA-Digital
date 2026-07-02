import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/category_model.dart';
import '../../controllers/product_controller.dart';
import '../../core/routes/app_routes.dart';

class CategoryCard extends StatelessWidget {
  final CategoryModel category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final pc = Get.find<ProductController>();

    return InkWell(
      onTap: () {
        pc.filterByCategory(category.id, category.name);
        Get.toNamed(AppRoutes.PRODUCT_LIST);
      },
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(category.imageUrl),
            backgroundColor: Colors.grey[200],
          ),
          const SizedBox(height: 8),
          Text(
            category.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          )
        ],
      ),
    );
  }
}
