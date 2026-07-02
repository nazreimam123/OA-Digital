import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math';
import '../../controllers/product_controller.dart';
import '../../data/models/product_model.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import '../../core/constants/app_colors.dart';

class AddProductView extends StatefulWidget {
  const AddProductView({super.key});

  @override
  State<AddProductView> createState() => _AddProductViewState();
}

class _AddProductViewState extends State<AddProductView> {
  final productController = Get.find<ProductController>();

  final nameCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final stockCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final imageCtrl = TextEditingController(text: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=150');

  String selectedCategory = 'cat_electronics';
  String selectedStatus = 'Active';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Product')),
      body: Center(
        child: Container(
          maxWidth: 600,
          padding: const EdgeInsets.all(32),
          child: ListView(
            children: [
              CustomTextField(label: 'Product Name', hint: 'Enter name', controller: nameCtrl),
              const SizedBox(height: 16),
              
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Category', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        const SizedBox(height: 6),
                        DropdownButtonFormField<String>(
                          value: selectedCategory,
                          items: ['cat_electronics', 'cat_fashion', 'cat_grocery', 'cat_home', 'cat_beauty', 'cat_sports']
                              .map((c) => DropdownMenuItem(value: c, child: Text(c.replaceAll('cat_', '').capitalizeFirst!)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => selectedCategory = v);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Status', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        const SizedBox(height: 6),
                        DropdownButtonFormField<String>(
                          value: selectedStatus,
                          items: ['Active', 'Draft']
                              .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => selectedStatus = v);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              Row(
                children: [
                  Expanded(child: CustomTextField(label: 'Price ($)', hint: '29.99', controller: priceCtrl)),
                  const SizedBox(width: 16),
                  Expanded(child: CustomTextField(label: 'Stock Quantity', hint: '100', controller: stockCtrl)),
                ],
              ),
              const SizedBox(height: 16),
              
              CustomTextField(label: 'Image Network URL', hint: 'https://...', controller: imageCtrl),
              const SizedBox(height: 16),
              
              CustomTextField(label: 'Description', hint: 'Brief specifications...', controller: descCtrl, maxLines: 3),
              const SizedBox(height: 32),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CustomButton(
                    text: 'Cancel',
                    isSecondary: true,
                    onPressed: () => Get.back(),
                  ),
                  const SizedBox(width: 16),
                  CustomButton(
                    text: 'Create Product',
                    onPressed: () {
                      final double? price = double.tryParse(priceCtrl.text);
                      final int? stock = int.tryParse(stockCtrl.text);
                      
                      if (nameCtrl.text.isEmpty || price == null || stock == null) {
                        Get.snackbar('Error', 'Please fill valid data in all fields.', backgroundColor: Colors.red, colorText: Colors.white);
                        return;
                      }

                      final newProd = ProductModel(
                        id: 'prod_' + (Random().nextInt(9000) + 1000).toString(),
                        categoryId: selectedCategory,
                        name: nameCtrl.text,
                        description: descCtrl.text,
                        price: price,
                        imageUrl: imageCtrl.text,
                        stock: stock,
                        status: stock == 0 ? 'Out of Stock' : selectedStatus,
                        rating: 5.0,
                      );
                      
                      productController.addProduct(newProd);
                    },
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
