import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../widgets/product_card.dart';

class ProductListView extends StatelessWidget {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    final pc = Get.find<ProductController>();

    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(pc.selectedCategoryName.value)),
      ),
      body: Obx(() => pc.filteredProducts.isEmpty
          ? const Center(child: Text('No products found in this category'))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: pc.filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                return ProductCard(product: pc.filteredProducts[index]);
              },
            )),
    );
  }
}
