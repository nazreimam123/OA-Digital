import 'order_item_model.dart';

class OrderModel {
  final String id;
  final String orderNumber;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String shippingAddress;
  final String paymentMethod;
  final String paymentStatus; // 'Paid' | 'Pending' | 'Failed' | 'Refunded'
  final String orderStatus; // 'Pending' | 'Processing' | 'Out for Delivery' | 'Delivered' | 'Cancelled'
  final double totalAmount;
  final DateTime createdAt;
  final List<OrderItemModel> items;

  OrderModel({
    required this.id,
    required this.orderNumber,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.shippingAddress,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.orderStatus,
    required this.totalAmount,
    required this.createdAt,
    required this.items,
  });

  OrderModel copyWith({
    String? paymentStatus,
    String? orderStatus,
  }) {
    return OrderModel(
      id: id,
      orderNumber: orderNumber,
      customerName: customerName,
      customerEmail: customerEmail,
      customerPhone: customerPhone,
      shippingAddress: shippingAddress,
      paymentMethod: paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      orderStatus: orderStatus ?? this.orderStatus,
      totalAmount: totalAmount,
      createdAt: createdAt,
      items: items,
    );
  }
}
