import 'package:get/get.dart';
import 'package:shopping_mobile_app/data/models/product_model.dart';
import '../data/dummy_data/dummy_data.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductController extends GetxController {
  final products = <ProductModel>[].obs;
  final filteredProducts = <ProductModel>[].obs;
  final searchedProducts = <ProductModel>[].obs;
  
  final searchQuery = ''.obs;
  final selectedCategoryName = ''.obs;
  final selectedProduct = Rxn<ProductModel>();
  final selectedProductQuantity = 1.obs;
  final favoriteProductIds = <String>{}.obs;

  bool get _useSupabase {
    try {
      Supabase.instance.client;
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  void loadProducts() async {
    if (_useSupabase) {
      try {
        final prodData = await Supabase.instance.client
            .from('products')
            .select()
            .neq('status', 'Draft');

        final List<ProductModel> prodList = (prodData as List).map((json) {
          return ProductModel(
            id: json['id'] as String,
            categoryId: json['category_id'] as String? ?? '',
            name: json['name'] as String,
            description: json['description'] as String? ?? '',
            price: (json['price'] as num?)?.toDouble() ?? 0.0,
            imageUrl: json['image_url'] as String? ?? '',
            stock: json['stock'] as int? ?? 0,
            rating: (json['rating'] as num?)?.toDouble() ?? 5.0,
          );
        }).toList();

        products.assignAll(prodList);
        filteredProducts.assignAll(prodList);
        
        // Fetch user wishlist if authenticated
        final user = Supabase.instance.client.auth.currentUser;
        if (user != null) {
          final wishData = await Supabase.instance.client
              .from('wishlist')
              .select('product_id')
              .eq('user_id', user.id);
          
          final List<String> wishList = (wishData as List)
              .map((item) => item['product_id'] as String)
              .toList();
          favoriteProductIds.assignAll(wishList);
        }
      } catch (e) {
        _loadMockProducts();
      }
    } else {
      _loadMockProducts();
    }
  }

  void _loadMockProducts() {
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

  void toggleFavorite(String productId) async {
    final user = _useSupabase ? Supabase.instance.client.auth.currentUser : null;
    
    if (favoriteProductIds.contains(productId)) {
      favoriteProductIds.remove(productId);
      if (user != null) {
        try {
          await Supabase.instance.client
              .from('wishlist')
              .delete()
              .eq('user_id', user.id)
              .eq('product_id', productId);
        } catch (_) {}
      }
    } else {
      favoriteProductIds.add(productId);
      if (user != null) {
        try {
          await Supabase.instance.client.from('wishlist').insert({
            'user_id': user.id,
            'product_id': productId,
          });
        } catch (_) {}
      }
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
