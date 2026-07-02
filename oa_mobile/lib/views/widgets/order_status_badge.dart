import 'package:flutter/material.dart';
import '../../data/models/order_model.dart';

class OrderStatusBadge extends StatelessWidget {
  final OrderStatus status;

  const OrderStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    String text;

    switch (status) {
      case OrderStatus.Pending:
        bg = Colors.amber[50]!;
        fg = Colors.amber[800]!;
        text = 'Pending';
        break;
      case OrderStatus.Processing:
        bg = Colors.blue[50]!;
        fg = Colors.blue[800]!;
        text = 'Processing';
        break;
      case OrderStatus.OutForDelivery:
        bg = Colors.purple[50]!;
        fg = Colors.purple[800]!;
        text = 'Out for Delivery';
        break;
      case OrderStatus.Delivered:
        bg = Colors.green[50]!;
        fg = Colors.green[800]!;
        text = 'Delivered';
        break;
      case OrderStatus.Cancelled:
        bg = Colors.red[50]!;
        fg = Colors.red[800]!;
        text = 'Cancelled';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(color: fg, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}
