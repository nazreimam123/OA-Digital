import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/admin_sidebar.dart';
import '../widgets/admin_top_bar.dart';
import '../widgets/status_badge.dart';
import '../widgets/custom_button.dart';
import '../widgets/confirm_delete_dialog.dart';
import '../../core/routes/app_routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/helpers.dart';

class ProductManagementView extends StatelessWidget {
  const ProductManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    final productController = Get.find<ProductController>();

    return Scaffold(
      drawer: ResponsiveLayout.isDesktop(context) ? null : const Drawer(child: AdminSidebar(activeRoute: AppRoutes.PRODUCTS)),
      body: Row(
        children: [
          if (ResponsiveLayout.isDesktop(context)) const AdminSidebar(activeRoute: AppRoutes.PRODUCTS),
          Expanded(
            child: Scaffold(
              appBar: AdminTopBar(title: 'Product Catalog', showDrawerButton: !ResponsiveLayout.isDesktop(context)),
              body: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    // Filter bar
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            onChanged: (v) => productController.search(v),
                            decoration: InputDecoration(
                              hintText: 'Search products by name...',
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Obx(() => DropdownButton<String>(
                          value: productController.selectedCategory.value,
                          items: ['All', 'cat_electronics', 'cat_fashion', 'cat_grocery', 'cat_home', 'cat_beauty', 'cat_sports']
                              .map((c) => DropdownMenuItem(
                                    value: c,
                                    child: Text(c == 'All' ? 'All Categories' : c.replaceAll('cat_', '').capitalizeFirst!),
                                  ))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) productController.filterByCategory(v);
                          },
                        )),
                        const SizedBox(width: 16),
                        CustomButton(
                          text: 'Add Product',
                          icon: Icons.add,
                          onPressed: () => Get.toNamed(AppRoutes.PRODUCT_ADD),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Products Table Card
                    Expanded(
                      child: Card(
                        child: Obx(() {
                          final list = productController.filteredProducts;
                          if (list.isEmpty) {
                            return const Center(child: Text('No products matched criteria.'));
                          }
                          return SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: SizedBox(
                              width: double.infinity,
                              child: DataTable(
                                columns: const [
                                  DataColumn(label: Text('Item')),
                                  DataColumn(label: Text('Category')),
                                  DataColumn(label: Text('Price')),
                                  DataColumn(label: Text('Stock')),
                                  DataColumn(label: Text('Status')),
                                  DataColumn(label: Text('Actions')),
                                ],
                                rows: list.map((p) => DataRow(
                                  cells: [
                                    DataCell(Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(4),
                                          child: Image.network(p.imageUrl, width: 32, height: 32, fit: BoxFit.cover),
                                        ),
                                        const SizedBox(width: 10),
                                        Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                                      ],
                                    )),
                                    DataCell(Text(p.categoryId.replaceAll('cat_', '').capitalizeFirst!)),
                                    DataCell(Text(Helpers.formatPrice(p.price))),
                                    DataCell(Text('${p.stock} units', style: TextStyle(color: p.stock <= 5 ? AppColors.danger : AppColors.textPrimary, fontWeight: p.stock <= 5 ? FontWeight.bold : FontWeight.normal))),
                                    DataCell(StatusBadge(status: p.status)),
                                    DataCell(Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.visibility, color: AppColors.info, size: 18),
                                          onPressed: () {
                                            productController.selectProduct(p);
                                            Get.toNamed(AppRoutes.PRODUCT_DETAIL);
                                          },
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.edit, color: AppColors.primary, size: 18),
                                          onPressed: () {
                                            productController.selectProduct(p);
                                            Get.toNamed(AppRoutes.PRODUCT_EDIT);
                                          },
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete, color: AppColors.danger, size: 18),
                                          onPressed: () {
                                            Get.dialog(ConfirmDeleteDialog(
                                              itemName: p.name,
                                              onDelete: () => productController.deleteProduct(p.id),
                                            ));
                                          },
                                        ),
                                      ],
                                    ))
                                  ],
                                )).toList(),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
