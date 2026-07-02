import 'package:get/get.dart';
import '../models/product_model.dart';
import '../data/dummy_data/dummy_data.dart';
import '../core/routes/app_routes.dart';

class ProductController extends GetxController {
  final products = <ProductModel>[].obs;
  final filteredProducts = <ProductModel>[].obs;
  
  final searchQuery = ''.obs;
  final selectedCategory = 'All'.obs;
  
  final selectedProduct = Rxn<ProductModel>();

  @override
  void onInit() {
    super.onInit();
    products.assignAll(dummyProducts);
    filteredProducts.assignAll(dummyProducts);
  }

  void addProduct(ProductModel product) {
    products.add(product);
    filterAndSearch();
    Get.back();
    Get.snackbar('Success', 'Product added successfully!', snackPosition: SnackPosition.BOTTOM);
  }

  void updateProduct(ProductModel product) {
    int index = products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      products[index] = product;
      filterAndSearch();
      Get.back();
      Get.snackbar('Success', 'Product updated successfully!', snackPosition: SnackPosition.BOTTOM);
    }
  }

  void deleteProduct(String id) {
    products.removeWhere((p) => p.id == id);
    filterAndSearch();
    Get.snackbar('Success', 'Product deleted successfully!', snackPosition: SnackPosition.BOTTOM);
  }

  void filterByCategory(String category) {
    selectedCategory.value = category;
    filterAndSearch();
  }

  void search(String query) {
    searchQuery.value = query;
    filterAndSearch();
  }

  void filterAndSearch() {
    var result = products.toList();
    if (selectedCategory.value != 'All') {
      result = result.where((p) => p.categoryId == selectedCategory.value).toList();
    }
    if (searchQuery.value.isNotEmpty) {
      result = result.where((p) => 
        p.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
        p.description.toLowerCase().contains(searchQuery.value.toLowerCase())
      ).toList();
    }
    filteredProducts.assignAll(result);
  }

  void selectProduct(ProductModel product) {
    selectedProduct.value = product;
  }
}
