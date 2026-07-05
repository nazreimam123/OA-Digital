import 'package:get/get.dart';
import 'package:shopping_mobile_app/data/models/cart_item_model.dart';
import 'package:shopping_mobile_app/data/models/order_model.dart';
import 'package:shopping_mobile_app/data/models/product_model.dart';
import 'package:shopping_mobile_app/data/models/user_model.dart';
import 'dart:math';
import '../core/routes/app_routes.dart';
import 'cart_controller.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth_controller.dart';

class OrderController extends GetxController {
  final orders = <OrderModel>[].obs;
  final selectedOrder = Rxn<OrderModel>();

  RealtimeChannel? _ordersChannel;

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
    loadOrders();

    // Listen to user auth state changes to subscribe/unsubscribe to user orders
    final authController = Get.find<AuthController>();
    ever(authController.user, (UserModel? user) {
      _setupOrdersSubscription(user?.uid);
    });
    if (authController.user.value != null) {
      _setupOrdersSubscription(authController.user.value!.uid);
    }
  }

  void _setupOrdersSubscription(String? userId) {
    if (_ordersChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_ordersChannel!);
      } catch (_) {}
      _ordersChannel = null;
    }

    if (userId == null || userId == 'guest_user' || userId.startsWith('guest')) {
      return;
    }

    if (!_useSupabase) return;

    try {
      _ordersChannel = Supabase.instance.client
          .channel('public:orders:user_$userId')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'orders',
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'user_id',
              value: userId,
            ),
            callback: (payload) {
              loadOrders();
            },
          );
      _ordersChannel!.subscribe();
    } catch (_) {}
  }

  @override
  void onClose() {
    if (_ordersChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_ordersChannel!);
      } catch (_) {}
    }
    super.onClose();
  }

  void loadOrders() async {
    final user = _useSupabase ? Supabase.instance.client.auth.currentUser : null;
    if (user != null) {
      try {
        final data = await Supabase.instance.client
            .from('orders')
            .select('*, order_items(*, products(*))')
            .eq('user_id', user.id)
            .order('created_at', ascending: false);

        final List<OrderModel> parsedOrders = (data as List).map((json) {
          final itemsList = json['order_items'] as List? ?? [];
          final items = itemsList.map((item) {
            final prodJson = item['products'] as Map<String, dynamic>?;
            final productId = (item['product_id'] as String?) ?? (prodJson?['id'] as String? ?? '');
            final productName = (prodJson?['name'] as String?) ?? 'Unknown Product';
            final imageUrl = (prodJson?['image_url'] as String?) ?? '';
            final price = (item['price'] as num?)?.toDouble() ?? 0.0;
            final quantity = item['quantity'] as int? ?? 1;

            final product = ProductModel(
              id: productId,
              categoryId: prodJson?['category_id'] as String? ?? '',
              name: productName,
              description: prodJson?['description'] as String? ?? '',
              price: price,
              imageUrl: imageUrl,
              stock: prodJson?['stock'] as int? ?? 0,
              rating: (prodJson?['rating'] as num?)?.toDouble() ?? 5.0,
            );
            return CartItemModel(
              product: product,
              quantity: quantity,
            );
          }).toList();

          return OrderModel(
            id: json['id'] as String,
            orderId: json['order_number'] as String,
            orderDate: DateTime.parse(json['order_date'] as String),
            items: items,
            deliveryCharge: (json['delivery_charge'] as num?)?.toDouble() ?? 0.0,
            totalAmount: (json['total_amount'] as num?)?.toDouble() ?? 0.0,
            status: _parseStatus(json['status'] as String? ?? 'Pending'),
            shippingAddress: json['shipping_address'] as String? ?? '',
            paymentMethod: json['payment_method'] as String? ?? '',
          );
        }).toList();

        orders.assignAll(parsedOrders);
      } catch (e) {
        _loadMockOrders();
      }
    } else {
      _loadMockOrders();
    }
  }

  void _loadMockOrders() {
    orders.add(OrderModel(
      orderId: 'ORD-74921',
      orderDate: DateTime.now().subtract(const Duration(days: 3)),
      items: [],
      deliveryCharge: 10.0,
      totalAmount: 129.99,
      status: OrderStatus.Delivered,
      shippingAddress: '128 Elegant Avenue, San Francisco, CA',
      paymentMethod: 'Mock Card Payment',
    ));
  }

  void placeMockOrder({
    required List<CartItemModel> items,
    required double totalAmount,
    required double deliveryCharge,
    required String address,
    required String paymentMethod,
  }) async {
    final user = _useSupabase ? Supabase.instance.client.auth.currentUser : null;
    String orderNum = 'ORD-' + (Random().nextInt(90000) + 10000).toString();
    
    // Copy the items to avoid any modification issues
    final List<CartItemModel> cartItemsList = List<CartItemModel>.from(items);
    String? orderIdInDb;

    if (user != null) {
      try {
        // Place transaction in Supabase
        final orderResponse = await Supabase.instance.client.from('orders').insert({
          'user_id': user.id,
          'order_number': orderNum,
          'delivery_charge': deliveryCharge,
          'total_amount': totalAmount,
          'shipping_address': address,
          'payment_method': paymentMethod,
          'status': 'Pending',
          'payment_status': 'Pending',
        }).select().single();

        orderIdInDb = orderResponse['id'] as String;

        // Insert order items
        final itemsToInsert = cartItemsList.map((item) => {
          'order_id': orderIdInDb,
          'product_id': item.product.id,
          'quantity': item.quantity,
          'price': item.product.price,
        }).toList();

        await Supabase.instance.client.from('order_items').insert(itemsToInsert);

        // Clear remote cart ONLY after order_items insert succeeds
        final cartController = Get.find<CartController>();
        cartController.clearCart();
      } catch (e) {
        Get.snackbar('Checkout Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
        return;
      }
    } else {
      // Clear local cart for guest
      final cartController = Get.find<CartController>();
      cartController.clearCart();
    }

    OrderModel newOrder = OrderModel(
      id: orderIdInDb,
      orderId: orderNum,
      orderDate: DateTime.now(),
      items: cartItemsList,
      deliveryCharge: deliveryCharge,
      totalAmount: totalAmount,
      status: OrderStatus.Pending,
      shippingAddress: address,
      paymentMethod: paymentMethod,
    );
    orders.insert(0, newOrder);
    selectedOrder.value = newOrder;

    // Refresh order list if online
    if (user != null) {
      loadOrders();
    }
    
    Get.offNamed(AppRoutes.ORDER_SUCCESS);
  }

  void setSelectedOrder(OrderModel order) async {
    selectedOrder.value = order;
    
    // Fetch order items if connected to Supabase and we have the DB uuid
    if (_useSupabase && order.id != null) {
      try {
        final response = await Supabase.instance.client
            .from('order_items')
            .select('''
              id,
              order_id,
              product_id,
              quantity,
              price,
              products (
                id,
                name,
                image_url
              )
            ''')
            .eq('order_id', order.id!);

        final List<CartItemModel> updatedItems = (response as List).map((json) {
          final product = json['products'] as Map<String, dynamic>?;
          final productId = json['product_id'] ?? product?['id'] ?? '';
          final productName = product?['name'] ?? 'Unknown Product';
          final imageUrl = product?['image_url'] ?? '';
          final price = (json['price'] as num?)?.toDouble() ?? 0.0;
          final quantity = json['quantity'] as int? ?? 1;

          return CartItemModel(
            product: ProductModel(
              id: productId,
              categoryId: product?['category_id'] as String? ?? '',
              name: productName,
              description: product?['description'] as String? ?? '',
              price: price,
              imageUrl: imageUrl,
              stock: product?['stock'] as int? ?? 0,
              rating: (product?['rating'] as num?)?.toDouble() ?? 5.0,
            ),
            quantity: quantity,
          );
        }).toList();

        // Update the items in the selected order
        order.items.clear();
        order.items.addAll(updatedItems);
        selectedOrder.refresh();
      } catch (e) {
        // Fallback or ignore if fails
      }
    }
  }

  OrderStatus _parseStatus(String val) {
    switch (val) {
      case 'Pending': return OrderStatus.Pending;
      case 'Processing': return OrderStatus.Processing;
      case 'OutForDelivery': return OrderStatus.OutForDelivery;
      case 'Delivered': return OrderStatus.Delivered;
      case 'Cancelled': return OrderStatus.Cancelled;
      default: return OrderStatus.Pending;
    }
  }
}
