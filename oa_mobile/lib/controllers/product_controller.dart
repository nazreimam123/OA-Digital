import 'package:get/get.dart';
import 'package:shopping_mobile_app/data/models/product_model.dart';
import '../data/dummy_data/dummy_data.dart';

class ProductController extends GetxController {
  final products = <ProductModel>[].obs;
  final filteredProducts = <ProductModel>[].obs;
  final searchedProducts = <ProductModel>[].obs;
  
  final searchQuery = ''.obs;
  final selectedCategoryName = ''.obs;
  final selectedProduct = Rxn<ProductModel>();
  final selectedProductQuantity = 1.obs;
  final favoriteProductIds = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    products.assignAll(dummyProducts);
    filteredProducts.assignAll(dummyProducts);
  }

  void filterByCategory(String categoryId, String categoryName) {
    selectedCategoryName.value = categoryName;
    filteredProducts.assignAll(
      products.where((p) => p.categoryId == categoryId).toList()
    );
  }

  void searchProducts(String query) {
    searchQuery.value = query;
    if (query.trim().isEmpty) {
      searchedProducts.clear();
    } else {
      searchedProducts.assignAll(
        products.where((p) => 
          p.name.toLowerCase().contains(query.toLowerCase()) || 
          p.description.toLowerCase().contains(query.toLowerCase())
        ).toList()
      );
    }
  }

  void setProductDetail(ProductModel product) {
    selectedProduct.value = product;
    selectedProductQuantity.value = 1;
  }

  void toggleFavorite(String productId) {
    if (favoriteProductIds.contains(productId)) {
      favoriteProductIds.remove(productId);
    } else {
      favoriteProductIds.add(productId);
    }
    favoriteProductIds.refresh();
  }

  List<ProductModel> getSimilarProducts(ProductModel product) {
    return products
        .where((p) => p.categoryId == product.categoryId && p.id != product.id)
        .take(4)
        .toList();
  }
}
