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

  RealtimeChannel? _categoriesChannel;
  RealtimeChannel? _productsChannel;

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
    _setupRealtime();
  }

  void _setupRealtime() {
    if (!_useSupabase) return;
    try {
      _categoriesChannel = Supabase.instance.client
          .channel('public:categories:home')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'categories',
            callback: (payload) {
              loadHomeData();
            },
          );
      _categoriesChannel!.subscribe();

      _productsChannel = Supabase.instance.client
          .channel('public:products:home')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'products',
            callback: (payload) {
              loadHomeData();
            },
          );
      _productsChannel!.subscribe();
    } catch (_) {}
  }

  @override
  void onClose() {
    if (_categoriesChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_categoriesChannel!);
      } catch (_) {}
    }
    if (_productsChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_productsChannel!);
      } catch (_) {}
    }
    super.onClose();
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
