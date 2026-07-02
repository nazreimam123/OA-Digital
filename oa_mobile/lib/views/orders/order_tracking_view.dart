import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/order_controller.dart';
import '../../data/models/order_model.dart';

class OrderTrackingView extends StatelessWidget {
  const OrderTrackingView({super.key});

  @override
  Widget build(BuildContext context) {
    final oc = Get.find<OrderController>();
    final order = oc.selectedOrder.value;

    if (order == null) {
      return const Scaffold(body: Center(child: Text('No order selected for tracking.')));
    }

    int currentStep = 0;
    if (order.status == OrderStatus.Pending) currentStep = 0;
    if (order.status == OrderStatus.Processing) currentStep = 1;
    if (order.status == OrderStatus.OutForDelivery) currentStep = 2;
    if (order.status == OrderStatus.Delivered) currentStep = 3;

    return Scaffold(
      appBar: AppBar(title: Text('Track Order ' + order.orderId)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Header card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Estimated Delivery', style: TextStyle(color: Colors.grey)),
                      const Text('In 2 - 3 Days', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF6366F1))),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Courier Partner', style: TextStyle(color: Colors.grey)),
                      const Text('Express Delivery Inc.', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            const Text('Tracking Timeline', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // Stepper timeline
            Theme(
              data: ThemeData(
                colorScheme: const ColorScheme.light(primary: Color(0xFF6366F1)),
              ),
              child: Stepper(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                currentStep: currentStep,
                controlsBuilder: (context, details) => Container(), // Hide step buttons
                steps: [
                  Step(
                    title: const Text('Order Placed'),
                    subtitle: const Text('We have received your order request.'),
                    content: Container(),
                    isActive: currentStep >= 0,
                    state: currentStep > 0 ? StepState.complete : StepState.editing,
                  ),
                  Step(
                    title: const Text('Processing'),
                    subtitle: const Text('Your products are being packed at our facility.'),
                    content: Container(),
                    isActive: currentStep >= 1,
                    state: currentStep > 1 ? StepState.complete : (currentStep == 1 ? StepState.editing : StepState.disabled),
                  ),
                  Step(
                    title: const Text('Out for Delivery'),
                    subtitle: const Text('Our courier partner has left to deliver.'),
                    content: Container(),
                    isActive: currentStep >= 2,
                    state: currentStep > 2 ? StepState.complete : (currentStep == 2 ? StepState.editing : StepState.disabled),
                  ),
                  Step(
                    title: const Text('Delivered'),
                    subtitle: const Text('Order has been delivered safely.'),
                    content: Container(),
                    isActive: currentStep >= 3,
                    state: currentStep == 3 ? StepState.complete : StepState.disabled,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),

            // Shipping Address and Items
            const Text('Delivery Address', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(order.shippingAddress, style: TextStyle(color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }
}
