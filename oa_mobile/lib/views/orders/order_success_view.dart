import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/order_controller.dart';
import '../../core/routes/app_routes.dart';
import '../widgets/custom_button.dart';

class OrderSuccessView extends StatelessWidget {
  const OrderSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    final oc = Get.find<OrderController>();
    final orderId = oc.selectedOrder.value?.orderId ?? 'ORD-00000';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              const CircleAvatar(
                radius: 50,
                backgroundColor: Color(0x1F10B981),
                child: Icon(Icons.check_circle_outline, size: 60, color: Color(0xFF10B981)),
              ),
              const SizedBox(height: 24),
              const Text('Order Placed Successfully!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('Your order has been recorded. Order Number: ' + orderId, style: const TextStyle(color: Colors.grey)),
              const Spacer(),
              CustomButton(
                text: 'Track Order Status',
                onPressed: () => Get.toNamed(AppRoutes.ORDER_TRACKING),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () => Get.offAllNamed(AppRoutes.HOME_NAVIGATION),
                child: const Text('Continue Shopping', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
