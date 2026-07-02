import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../../data/models/product_model.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';

class EditProductView extends StatefulWidget {
  const EditProductView({super.key});

  @override
  State<EditProductView> createState() => _EditProductViewState();
}

class _EditProductViewState extends State<EditProductView> {
  final productController = Get.find<ProductController>();

  late TextEditingController nameCtrl;
  late TextEditingController priceCtrl;
  late TextEditingController stockCtrl;
  late TextEditingController descCtrl;
  late TextEditingController imageCtrl;

  late String selectedCategory;
  late String selectedStatus;
  late ProductModel originalProduct;

  @override
  void initState() {
    super.initState();
    originalProduct = productController.selectedProduct.value!;
    
    nameCtrl = TextEditingController(text: originalProduct.name);
    priceCtrl = TextEditingController(text: originalProduct.price.toString());
    stockCtrl = TextEditingController(text: originalProduct.stock.toString());
    descCtrl = TextEditingController(text: originalProduct.description);
    imageCtrl = TextEditingController(text: originalProduct.imageUrl);
    
    selectedCategory = originalProduct.categoryId;
    selectedStatus = originalProduct.status;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Product: ${originalProduct.name}')),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600),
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
                          items: ['Active', 'Draft', 'Out of Stock']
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
                  Expanded(child: CustomTextField(label: 'Price (\$)', hint: '29.99', controller: priceCtrl)),
                  const SizedBox(width: 16),
                  Expanded(child: CustomTextField(label: 'Stock Quantity', hint: '100', controller: stockCtrl)),
                ],
              ),
              const SizedBox(height: 16),
              
              CustomTextField(label: 'Image Network URL', hint: 'https://...', controller: imageCtrl),
              const SizedBox(height: 16),
              
              CustomTextField(label: 'Description', hint: 'Specifications...', controller: descCtrl, maxLines: 3),
              const SizedBox(height: 32),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CustomButton(text: 'Cancel', isSecondary: true, onPressed: () => Get.back()),
                  const SizedBox(width: 16),
                  CustomButton(
                    text: 'Save Changes',
                    onPressed: () {
                      final double? price = double.tryParse(priceCtrl.text);
                      final int? stock = int.tryParse(stockCtrl.text);
                      
                      if (nameCtrl.text.isEmpty || price == null || stock == null) {
                        Get.snackbar('Error', 'Please enter valid inputs.', backgroundColor: Colors.red, colorText: Colors.white);
                        return;
                      }

                      final updatedProd = originalProduct.copyWith(
                        name: nameCtrl.text,
                        categoryId: selectedCategory,
                        price: price,
                        stock: stock,
                        imageUrl: imageCtrl.text,
                        description: descCtrl.text,
                        status: stock == 0 ? 'Out of Stock' : selectedStatus,
                      );
                      
                      productController.updateProduct(updatedProd);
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
