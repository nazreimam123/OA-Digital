import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../widgets/status_badge.dart';
import '../widgets/custom_button.dart';
import '../../core/routes/app_routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/helpers.dart';

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final productController = Get.find<ProductController>();
    final p = productController.selectedProduct.value!;

    return Scaffold(
      appBar: AppBar(title: const Text('Product Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(p.imageUrl, width: 300, height: 300, fit: BoxFit.cover),
                ),
                const SizedBox(width: 40),

                // Content Column
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          StatusBadge(status: p.status),
                          const SizedBox(width: 10),
                          Text(p.categoryId.replaceAll('cat_', '').toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textLight, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(p.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 24, color: AppColors.textPrimary)),
                      const SizedBox(height: 10),
                      Text(Helpers.formatPrice(p.price), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: AppColors.primary)),
                      
                      const Divider(height: 32),
                      
                      const Text('Description', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 8),
                      Text(p.description, style: const TextStyle(color: AppColors.textSecondary, height: 1.5)),
                      
                      const Divider(height: 32),
                      
                      Row(
                        children: [
                          _buildMetaTile('In Stock', '${p.stock} units'),
                          const SizedBox(width: 40),
                          _buildMetaTile('Average Rating', p.rating.toString()),
                        ],
                      ),
                      
                      const SizedBox(height: 40),
                      CustomButton(
                        text: 'Edit Product Settings',
                        icon: Icons.edit,
                        onPressed: () => Get.toNamed(AppRoutes.PRODUCT_EDIT),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetaTile(String label, String val) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: AppColors.textLight, fontSize: 11, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textPrimary)),
      ],
    );
  }
}
