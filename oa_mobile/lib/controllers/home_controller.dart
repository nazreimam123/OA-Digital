import 'package:get/get.dart';
import 'package:shopping_mobile_app/data/models/category_model.dart';
import 'package:shopping_mobile_app/data/models/product_model.dart';

import '../data/dummy_data/dummy_data.dart';

class HomeController extends GetxController {
  final categories = <CategoryModel>[].obs;
  final popularProducts = <ProductModel>[].obs;
  final recommendedProducts = <ProductModel>[].obs;
  final activeBannerIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadHomeData();
  }

  void loadHomeData() {
    categories.assignAll(dummyCategories);
    popularProducts.assignAll(dummyProducts.where((p) => p.rating >= 4.7).toList());
    recommendedProducts.assignAll(dummyProducts.where((p) => p.price < 50.0).toList());
  }
}
