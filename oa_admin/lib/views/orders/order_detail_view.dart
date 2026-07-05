import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/order_controller.dart';
import '../widgets/status_badge.dart';
import '../widgets/custom_button.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/helpers.dart';

class OrderDetailView extends StatefulWidget {
  const OrderDetailView({super.key});

  @override
  State<OrderDetailView> createState() => _OrderDetailViewState();
}

class _OrderDetailViewState extends State<OrderDetailView> {
  final orderController = Get.find<OrderController>();
  late String statusDropdown;

  @override
  void initState() {
    super.initState();
    statusDropdown = orderController.selectedOrder.value!.orderStatus;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Specifications')),
      body: Obx(() {
        final o = orderController.selectedOrder.value!;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Headline detail cards
              Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Order: ${o.orderNumber}', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                          const SizedBox(height: 4),
                          Text('Placed on ${Helpers.formatDate(o.createdAt)}', style: const TextStyle(color: AppColors.textLight)),
                        ],
                      ),
                      Row(
                        children: [
                          DropdownButton<String>(
                            value: statusDropdown,
                            items: ['Pending', 'Processing', 'Out for Delivery', 'Delivered', 'Cancelled']
                                .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                                .toList(),
                            onChanged: (v) {
                              if (v != null) setState(() => statusDropdown = v);
                            },
                          ),
                          const SizedBox(width: 16),
                          CustomButton(
                            text: 'Update Status',
                            onPressed: () {
                              orderController.updateOrderStatus(o.id, statusDropdown);
                            },
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Side: Shipping and Order items
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Order Items', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                const Divider(height: 24),
                                ListView.separated(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: o.items.length,
                                  separatorBuilder: (context, index) => const Divider(),
                                  itemBuilder: (context, index) {
                                    final item = o.items[index];
                                    return ListTile(
                                      leading: ClipRRect(
                                        borderRadius: BorderRadius.circular(4),
                                        child: item.imageUrl.isEmpty
                                            ? Container(
                                                width: 40,
                                                height: 40,
                                                color: Colors.grey.shade200,
                                                child: const Icon(
                                                  Icons.image_not_supported,
                                                  size: 20,
                                                  color: Colors.grey,
                                                ),
                                              )
                                            : Image.network(
                                                item.imageUrl,
                                                width: 40,
                                                height: 40,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error, stackTrace) => Container(
                                                  width: 40,
                                                  height: 40,
                                                  color: Colors.grey.shade200,
                                                  child: const Icon(
                                                    Icons.image_not_supported,
                                                    size: 20,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ),
                                      ),
                                      title: Text(item.productName, style: const TextStyle(fontWeight: FontWeight.bold)),
                                      subtitle: Text('${item.quantity} x ${Helpers.formatPrice(item.price)}'),
                                      trailing: Text(Helpers.formatPrice(item.subtotal), style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                                    );
                                  },
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),

                  // Right Side: Customer info & billing
                  Expanded(
                    flex: 1,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Billing & Customer Details', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            const Divider(height: 24),
                            
                            _buildInfoSection('Customer Name', o.customerName),
                            _buildInfoSection('Email', o.customerEmail),
                            _buildInfoSection('Phone', o.customerPhone),
                            _buildInfoSection('Shipping Address', o.shippingAddress),
                            
                            const Divider(height: 24),
                            
                            _buildInfoSection('Payment Method', o.paymentMethod),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Payment Status', style: TextStyle(color: AppColors.textLight)),
                                StatusBadge(status: o.paymentStatus),
                              ],
                            ),
                            
                            const Divider(height: 24),
                            
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Total Invoice Amount', style: TextStyle(fontWeight: FontWeight.bold)),
                                Text(Helpers.formatPrice(o.totalAmount), style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary, fontSize: 16)),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        );
      }),
    );
  }

  Widget _buildInfoSection(String label, String val) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textLight, fontSize: 11)),
          const SizedBox(height: 2),
          Text(val, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        ],
      ),
    );
  }
}
