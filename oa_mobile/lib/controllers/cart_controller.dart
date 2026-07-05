import 'package:get/get.dart';
import 'package:shopping_mobile_app/common/widget/snack_bar.dart';
import 'package:shopping_mobile_app/data/models/cart_item_model.dart';
import 'package:shopping_mobile_app/data/models/product_model.dart';
import 'package:shopping_mobile_app/data/models/user_model.dart';
import '../core/constants/app_constants.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth_controller.dart';

class CartController extends GetxController {
  final cartItems = <CartItemModel>[].obs;

  RealtimeChannel? _cartChannel;

  bool get _useSupabase {
    try {
      Supabase.instance.client;
      return true;
    } catch (_) {
      return false;
    }
  }

  double get subtotal => cartItems.fold(0, (sum, item) => sum + item.subtotal);
  double get deliveryCharge =>
      cartItems.isEmpty ? 0.0 : AppConstants.deliveryCharge;
  double get total => subtotal + deliveryCharge;
  int get itemCount => cartItems.fold(0, (sum, item) => sum + item.quantity);

  @override
  void onInit() {
    super.onInit();
    loadCart();

    // Listen to user auth state changes to subscribe/unsubscribe to user cart
    final authController = Get.find<AuthController>();
    ever(authController.user, (UserModel? user) {
      _setupCartSubscription(user?.uid);
    });
    if (authController.user.value != null) {
      _setupCartSubscription(authController.user.value!.uid);
    }
  }

  void _setupCartSubscription(String? userId) {
    if (_cartChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_cartChannel!);
      } catch (_) {}
      _cartChannel = null;
    }

    if (userId == null || userId == 'guest_user' || userId.startsWith('guest')) {
      return;
    }

    if (!_useSupabase) return;

    try {
      _cartChannel = Supabase.instance.client
          .channel('public:cart_items:user_$userId')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'cart_items',
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'user_id',
              value: userId,
            ),
            callback: (payload) {
              loadCart();
            },
          );
      _cartChannel!.subscribe();
    } catch (_) {}
  }

  @override
  void onClose() {
    if (_cartChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_cartChannel!);
      } catch (_) {}
    }
    super.onClose();
  }

  void loadCart() async {
    final user =
        _useSupabase ? Supabase.instance.client.auth.currentUser : null;
    if (user != null) {
      try {
        final data = await Supabase.instance.client
            .from('cart_items')
            .select('quantity, products(*)')
            .eq('user_id', user.id);

        final List<CartItemModel> items = (data as List).map((json) {
          final prodJson = json['products'] as Map<String, dynamic>;
          final product = ProductModel(
            id: prodJson['id'] as String,
            categoryId: prodJson['category_id'] as String? ?? '',
            name: prodJson['name'] as String,
            description: prodJson['description'] as String? ?? '',
            price: (prodJson['price'] as num?)?.toDouble() ?? 0.0,
            imageUrl: prodJson['image_url'] as String? ?? '',
            stock: prodJson['stock'] as int? ?? 0,
            rating: (prodJson['rating'] as num?)?.toDouble() ?? 5.0,
          );
          return CartItemModel(
            product: product,
            quantity: json['quantity'] as int? ?? 1,
          );
        }).toList();
        cartItems.assignAll(items);
      } catch (_) {}
    }
  }

  void addToCart(ProductModel product, {int quantity = 1}) async {
    final user =
        _useSupabase ? Supabase.instance.client.auth.currentUser : null;

    int index = cartItems.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      cartItems[index].quantity += quantity;
      cartItems.refresh();
      if (user != null) {
        try {
          await Supabase.instance.client
              .from('cart_items')
              .update({'quantity': cartItems[index].quantity})
              .eq('user_id', user.id)
              .eq('product_id', product.id);
        } catch (_) {}
      }
    } else {
      cartItems.add(CartItemModel(product: product, quantity: quantity));
      if (user != null) {
        try {
          await Supabase.instance.client.from('cart_items').insert({
            'user_id': user.id,
            'product_id': product.id,
            'quantity': quantity,
          });
        } catch (_) {}
      }
    }
    CustomSnackbar.success(
      title: 'Added to Cart',
      message: product.name + ' added successfully!',
    );
  }

  void removeFromCart(String productId) async {
    final user =
        _useSupabase ? Supabase.instance.client.auth.currentUser : null;
    cartItems.removeWhere((item) => item.product.id == productId);
    cartItems.refresh();

    if (user != null) {
      try {
        await Supabase.instance.client
            .from('cart_items')
            .delete()
            .eq('user_id', user.id)
            .eq('product_id', productId);
      } catch (_) {}
    }
  }

  void updateQuantity(String productId, int delta) async {
    final user =
        _useSupabase ? Supabase.instance.client.auth.currentUser : null;
    int index = cartItems.indexWhere((item) => item.product.id == productId);
    if (index != -1) {
      int newQty = cartItems[index].quantity + delta;
      if (newQty > 0) {
        cartItems[index].quantity = newQty;
        cartItems.refresh();
        if (user != null) {
          try {
            await Supabase.instance.client
                .from('cart_items')
                .update({'quantity': newQty})
                .eq('user_id', user.id)
                .eq('product_id', productId);
          } catch (_) {}
        }
      } else {
        removeFromCart(productId);
      }
    }
  }

  void clearCart() async {
    final user =
        _useSupabase ? Supabase.instance.client.auth.currentUser : null;
    cartItems.clear();

    if (user != null) {
      try {
        await Supabase.instance.client
            .from('cart_items')
            .delete()
            .eq('user_id', user.id);
      } catch (_) {}
    }
  }
}
