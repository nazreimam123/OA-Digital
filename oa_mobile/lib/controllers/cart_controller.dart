import 'package:get/get.dart';
import 'package:shopping_mobile_app/data/models/cart_item_model.dart';
import 'package:shopping_mobile_app/data/models/product_model.dart';

import '../core/constants/app_constants.dart';

class CartController extends GetxController {
  final cartItems = <CartItemModel>[].obs;

  double get subtotal => cartItems.fold(0, (sum, item) => sum + item.subtotal);
  double get deliveryCharge => cartItems.isEmpty ? 0.0 : AppConstants.deliveryCharge;
  double get total => subtotal + deliveryCharge;
  int get itemCount => cartItems.fold(0, (sum, item) => sum + item.quantity);

  void addToCart(ProductModel product, {int quantity = 1}) {
    int index = cartItems.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      cartItems[index].quantity += quantity;
      cartItems.refresh();
    } else {
      cartItems.add(CartItemModel(product: product, quantity: quantity));
    }
    Get.snackbar(
      'Added to Cart',
      product.name + ' added successfully!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void removeFromCart(String productId) {
    cartItems.removeWhere((item) => item.product.id == productId);
    cartItems.refresh();
  }

  void updateQuantity(String productId, int delta) {
    int index = cartItems.indexWhere((item) => item.product.id == productId);
    if (index != -1) {
      int newQty = cartItems[index].quantity + delta;
      if (newQty > 0) {
        cartItems[index].quantity = newQty;
        cartItems.refresh();
      } else {
        removeFromCart(productId);
      }
    }
  }

  void clearCart() {
    cartItems.clear();
  }
}
