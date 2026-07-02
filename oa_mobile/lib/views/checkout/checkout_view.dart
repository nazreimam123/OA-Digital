import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/order_controller.dart';
import '../widgets/custom_button.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  String selectedMethod = 'card';

  @override
  Widget build(BuildContext context) {
    final cc = Get.find<CartController>();
    final ac = Get.find<AuthController>();
    final oc = Get.find<OrderController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Shipping Address Card
            const Text('Shipping Address', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.location_on_outlined, color: Color(0xFF6366F1), size: 30),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(ac.user.value?.name ?? 'Guest User', style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(ac.user.value?.address ?? 'No address provided, edit in profile.', style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Order Summary items
            const Text('Order Items', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: cc.cartItems.length,
              itemBuilder: (context, index) {
                final item = cc.cartItems[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(backgroundImage: NetworkImage(item.product.imageUrl)),
                  title: Text(item.product.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: Text(item.quantity.toString() + ' x \$' + item.product.price.toStringAsFixed(2)),
                  trailing: Text('\$' + item.subtotal.toStringAsFixed(2), style: const TextStyle(fontWeight: FontWeight.bold)),
                );
              },
            ),
            const SizedBox(height: 24),

            // Payment Methods list
            const Text('Payment Method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            RadioListTile<String>(
              title: const Text('Mock Card Payment'),
              secondary: const Icon(Icons.credit_card, color: Color(0xFF6366F1)),
              value: 'card',
              groupValue: selectedMethod,
              onChanged: (val) => setState(() => selectedMethod = val!),
            ),
            RadioListTile<String>(
              title: const Text('UPI Mock Payment'),
              secondary: const Icon(Icons.account_balance_wallet, color: Color(0xFF6366F1)),
              value: 'upi',
              groupValue: selectedMethod,
              onChanged: (val) => setState(() => selectedMethod = val!),
            ),
            RadioListTile<String>(
              title: const Text('Cash on Delivery (COD)'),
              secondary: const Icon(Icons.local_shipping, color: Color(0xFF6366F1)),
              value: 'cod',
              groupValue: selectedMethod,
              onChanged: (val) => setState(() => selectedMethod = val!),
            ),

            const SizedBox(height: 32),

            // Grand Total Summary
            Card(
              color: Colors.grey[50],
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Items Total'),
                        Text('\$' + cc.subtotal.toStringAsFixed(2)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Delivery Charge'),
                        Text('\$' + cc.deliveryCharge.toStringAsFixed(2)),
                      ],
                    ),
                    const Divider(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total Amount', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text('\$' + cc.total.toStringAsFixed(2), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF6366F1))),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Order Button
            CustomButton(
              text: 'Place Order',
              onPressed: () {
                oc.placeMockOrder(
                  items: cc.cartItems,
                  totalAmount: cc.total,
                  deliveryCharge: cc.deliveryCharge,
                  address: ac.user.value?.address ?? 'Customer Home Address',
                  paymentMethod: selectedMethod == 'card' ? 'Mock Card Payment' : (selectedMethod == 'upi' ? 'UPI Mock Payment' : 'Cash on Delivery'),
                );
                cc.clearCart();
              },
            ),
          ],
        ),
      ),
    );
  }
}
