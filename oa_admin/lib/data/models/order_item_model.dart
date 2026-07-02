class OrderItemModel {
  final String productId;
  final String productName;
  final String imageUrl;
  final int quantity;
  final double price;

  OrderItemModel({
    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.quantity,
    required this.price,
  });

  double get subtotal => price * quantity;
}
