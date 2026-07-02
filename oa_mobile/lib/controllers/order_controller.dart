import 'package:get/get.dart';
import 'package:shopping_mobile_app/data/models/cart_item_model.dart';
import 'package:shopping_mobile_app/data/models/order_model.dart';
import 'dart:math';

import '../core/routes/app_routes.dart';

class OrderController extends GetxController {
  final orders = <OrderModel>[].obs;
  final selectedOrder = Rxn<OrderModel>();

  @override
  void onInit() {
    super.onInit();
    // Seed one historic mock order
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
  }) {
    String mockId = 'ORD-' + (Random().nextInt(90000) + 10000).toString();
    OrderModel newOrder = OrderModel(
      orderId: mockId,
      orderDate: DateTime.now(),
      items: List.from(items),
      deliveryCharge: deliveryCharge,
      totalAmount: totalAmount,
      status: OrderStatus.Pending,
      shippingAddress: address,
      paymentMethod: paymentMethod,
    );
    orders.add(newOrder);
    selectedOrder.value = newOrder;
    Get.offNamed(AppRoutes.ORDER_SUCCESS);
  }

  void setSelectedOrder(OrderModel order) {
    selectedOrder.value = order;
  }
}
