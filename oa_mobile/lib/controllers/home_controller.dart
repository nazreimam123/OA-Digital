import 'package:get/get.dart';
import 'package:shopping_mobile_app/data/models/category_model.dart';
import 'package:shopping_mobile_app/data/models/product_model.dart';
import '../data/dummy_data/dummy_data.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeController extends GetxController {
  final categories = <CategoryModel>[].obs;
  final popularProducts = <ProductModel>[].obs;
  final recommendedProducts = <ProductModel>[].obs;
  final activeBannerIndex = 0.obs;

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
    loadHomeData();
  }

  void loadHomeData() async {
    if (_useSupabase) {
      try {
        // Load categories
        final catData =
            await Supabase.instance.client.from('categories').select();
        final List<CategoryModel> catList = (catData as List).map((json) {
          return CategoryModel(
            id: json['id'] as String,
            name: json['name'] as String,
            imageUrl: json['image_url'] as String? ?? '',
          );
        }).toList();
        categories.assignAll(catList);

        // Load active products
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

        // popularProducts.assignAll(prodList.where((p) => p.rating >= 4.7).toList());
        popularProducts.assignAll(prodList);
        recommendedProducts
            .assignAll(prodList.where((p) => p.price < 50.0).toList());
      } catch (e) {
        _loadMockHomeData();
      }
    } else {
      _loadMockHomeData();
    }
  }

  void _loadMockHomeData() {
    categories.assignAll(dummyCategories);
    popularProducts
        .assignAll(dummyProducts.where((p) => p.rating >= 4.7).toList());
    recommendedProducts
        .assignAll(dummyProducts.where((p) => p.price < 50.0).toList());
  }
}
