import 'package:get/get.dart';
import '../data/models/product_model.dart';
import '../data/dummy_data/dummy_data.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductController extends GetxController {
  final products = <ProductModel>[].obs;
  final filteredProducts = <ProductModel>[].obs;
  
  final searchQuery = ''.obs;
  final selectedCategory = 'All'.obs;
  
  final selectedProduct = Rxn<ProductModel>();

  RealtimeChannel? _productsChannel;
  RealtimeChannel? _categoriesChannel;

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
    _setupRealtime();
  }

  void _setupRealtime() {
    if (!_useSupabase) return;
    try {
      _productsChannel = Supabase.instance.client
          .channel('public:products:admin')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'products',
            callback: (payload) {
              loadProducts();
            },
          );
      _productsChannel!.subscribe();

      _categoriesChannel = Supabase.instance.client
          .channel('public:categories:admin')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'categories',
            callback: (payload) {
              loadProducts();
            },
          );
      _categoriesChannel!.subscribe();
    } catch (_) {}
  }

  @override
  void onClose() {
    if (_productsChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_productsChannel!);
      } catch (_) {}
    }
    if (_categoriesChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_categoriesChannel!);
      } catch (_) {}
    }
    super.onClose();
  }

  void loadProducts() async {
    if (_useSupabase) {
      try {
        final prodData = await Supabase.instance.client
            .from('products')
            .select()
            .order('created_at', ascending: false);

        final List<ProductModel> prodList = (prodData as List).map((json) {
          return ProductModel(
            id: json['id'] as String,
            categoryId: json['category_id'] as String? ?? '',
            name: json['name'] as String,
            description: json['description'] as String? ?? '',
            price: (json['price'] as num?)?.toDouble() ?? 0.0,
            imageUrl: json['image_url'] as String? ?? '',
            stock: json['stock'] as int? ?? 0,
            status: json['status'] as String? ?? 'Active',
            rating: (json['rating'] as num?)?.toDouble() ?? 5.0,
          );
        }).toList();

        products.assignAll(prodList);
        filteredProducts.assignAll(prodList);
        filterAndSearch();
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

  void addProduct(ProductModel product) async {
    if (_useSupabase) {
      try {
        await Supabase.instance.client.from('products').insert({
          'id': product.id,
          'category_id': product.categoryId.isEmpty ? null : product.categoryId,
          'name': product.name,
          'description': product.description,
          'price': product.price,
          'image_url': product.imageUrl,
          'stock': product.stock,
          'status': product.status,
          'rating': product.rating,
        });
        products.insert(0, product);
      } catch (e) {
        Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
        return;
      }
    } else {
      products.add(product);
    }
    
    filterAndSearch();
    Get.back();
    Get.snackbar('Success', 'Product added successfully!', snackPosition: SnackPosition.BOTTOM);
  }

  void updateProduct(ProductModel product) async {
    if (_useSupabase) {
      try {
        await Supabase.instance.client.from('products').update({
          'category_id': product.categoryId.isEmpty ? null : product.categoryId,
          'name': product.name,
          'description': product.description,
          'price': product.price,
          'image_url': product.imageUrl,
          'stock': product.stock,
          'status': product.status,
          'rating': product.rating,
        }).eq('id', product.id);

        int index = products.indexWhere((p) => p.id == product.id);
        if (index != -1) {
          products[index] = product;
        }
      } catch (e) {
        Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
        return;
      }
    } else {
      int index = products.indexWhere((p) => p.id == product.id);
      if (index != -1) {
        products[index] = product;
      }
    }

    filterAndSearch();
    Get.back();
    Get.snackbar('Success', 'Product updated successfully!', snackPosition: SnackPosition.BOTTOM);
  }

  void deleteProduct(String id) async {
    if (_useSupabase) {
      try {
        await Supabase.instance.client.from('products').delete().eq('id', id);
        products.removeWhere((p) => p.id == id);
      } catch (e) {
        Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
        return;
      }
    } else {
      products.removeWhere((p) => p.id == id);
    }
    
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
