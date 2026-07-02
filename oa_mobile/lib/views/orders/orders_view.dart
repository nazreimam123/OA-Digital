import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/order_controller.dart';
import '../../core/routes/app_routes.dart';
import '../widgets/order_status_badge.dart';
import '../widgets/empty_state_widget.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    final oc = Get.find<OrderController>();

    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: Obx(() {
        if (oc.orders.isEmpty) {
          return const EmptyStateWidget(
            title: 'No Orders Yet',
            description: 'You have not placed any orders yet. Tap shop and get something!',
            icon: Icons.receipt_long_outlined,
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: oc.orders.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final order = oc.orders[index];
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Order ID: ' + order.orderId, style: const TextStyle(fontWeight: FontWeight.bold)),
                        OrderStatusBadge(status: order.status),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('Date: ' + order.orderDate.toString().split(' ')[0], style: const TextStyle(color: Colors.grey)),
                    const Divider(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total Amount: \$' + order.totalAmount.toStringAsFixed(2), style: const TextStyle(fontWeight: FontWeight.bold)),
                        TextButton(
                          child: const Text('View Details'),
                          onPressed: () {
                            oc.setSelectedOrder(order);
                            Get.toNamed(AppRoutes.ORDER_TRACKING);
                          },
                        )
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
