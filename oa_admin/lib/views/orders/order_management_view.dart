import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/order_controller.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/admin_sidebar.dart';
import '../widgets/admin_top_bar.dart';
import '../widgets/status_badge.dart';
import '../../core/routes/app_routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/helpers.dart';

class OrderManagementView extends StatelessWidget {
  const OrderManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    final orderController = Get.find<OrderController>();

    return Scaffold(
      drawer: ResponsiveLayout.isDesktop(context) ? null : const Drawer(child: AdminSidebar(activeRoute: AppRoutes.ORDERS)),
      body: Row(
        children: [
          if (ResponsiveLayout.isDesktop(context)) const AdminSidebar(activeRoute: AppRoutes.ORDERS),
          Expanded(
            child: Scaffold(
              appBar: AdminTopBar(title: 'Order Dispatch Console', showDrawerButton: !ResponsiveLayout.isDesktop(context)),
              body: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    // Search and filter row
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            onChanged: (v) => orderController.searchOrders(v),
                            decoration: InputDecoration(
                              hintText: 'Search orders by customer or ORD-ID...',
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Obx(() => DropdownButton<String>(
                          value: orderController.selectedStatus.value,
                          items: ['All', 'Pending', 'Processing', 'Out for Delivery', 'Delivered', 'Cancelled']
                              .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) orderController.filterByStatus(v);
                          },
                        )),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Order list Card
                    Expanded(
                      child: Card(
                        child: Obx(() {
                          final oList = orderController.filteredOrders;
                          if (oList.isEmpty) {
                            return const Center(child: Text('No matching orders found.'));
                          }
                          return SingleChildScrollView(
                            child: SizedBox(
                              width: double.infinity,
                              child: DataTable(
                                columns: const [
                                  DataColumn(label: Text('Order Number')),
                                  DataColumn(label: Text('Customer')),
                                  DataColumn(label: Text('Date')),
                                  DataColumn(label: Text('Total')),
                                  DataColumn(label: Text('Payment')),
                                  DataColumn(label: Text('Delivery Status')),
                                  DataColumn(label: Text('Action')),
                                ],
                                rows: oList.map((o) => DataRow(
                                  cells: [
                                    DataCell(Text(o.orderNumber, style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Courier'))),
                                    DataCell(Text(o.customerName)),
                                    DataCell(Text(Helpers.formatDate(o.createdAt))),
                                    DataCell(Text(Helpers.formatPrice(o.totalAmount), style: const TextStyle(fontWeight: FontWeight.bold))),
                                    DataCell(StatusBadge(status: o.paymentStatus)),
                                    DataCell(StatusBadge(status: o.orderStatus)),
                                    DataCell(IconButton(
                                      icon: const Icon(Icons.arrow_forward_outlined, color: AppColors.primary),
                                      onPressed: () {
                                        orderController.selectOrder(o);
                                        Get.toNamed(AppRoutes.ORDER_DETAIL);
                                      },
                                    ))
                                  ],
                                )).toList(),
                              ),
                            ),
                          );
                        }),
                      ),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
