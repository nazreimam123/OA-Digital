import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/cart_controller.dart';
import '../../core/routes/app_routes.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/price_summary_card.dart';
import '../widgets/custom_button.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final cc = Get.find<CartController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: Obx(() {
        if (cc.cartItems.isEmpty) {
          return const EmptyStateWidget(
            title: 'Your Cart is Empty',
            description: "Looks like you haven't added any items yet. Start shopping!",
            icon: Icons.shopping_cart_outlined,
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: cc.cartItems.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final item = cc.cartItems[index];
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              item.product.imageUrl,
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                                const SizedBox(height: 4),
                                Text('\$' + item.product.price.toStringAsFixed(2), style: const TextStyle(color: Color(0xFF6366F1), fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                                onPressed: () => cc.removeFromCart(item.product.id),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove_circle_outline, size: 18),
                                    onPressed: () => cc.updateQuantity(item.product.id, -1),
                                  ),
                                  Text(item.quantity.toString(), style: const TextStyle(fontWeight: FontWeight.bold)),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle_outline, size: 18),
                                    onPressed: () => cc.updateQuantity(item.product.id, 1),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  PriceSummaryCard(
                    subtotal: cc.subtotal,
                    deliveryCharge: cc.deliveryCharge,
                    total: cc.total,
                  ),
                  const SizedBox(height: 16),
                  CustomButton(
                    text: 'Checkout Now',
                    onPressed: () => Get.toNamed(AppRoutes.CHECKOUT),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
