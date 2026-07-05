import 'cart_item_model.dart';

enum OrderStatus {
  Pending,
  Processing,
  OutForDelivery,
  Delivered,
  Cancelled
}

class OrderModel {
  final String? id;
  final String orderId;
  final DateTime orderDate;
  final List<CartItemModel> items;
  final double deliveryCharge;
  final double totalAmount;
  OrderStatus status;
  final String shippingAddress;
  final String paymentMethod;

  OrderModel({
    this.id,
    required this.orderId,
    required this.orderDate,
    required this.items,
    required this.deliveryCharge,
    required this.totalAmount,
    this.status = OrderStatus.Pending,
    required this.shippingAddress,
    required this.paymentMethod,
  });
}
