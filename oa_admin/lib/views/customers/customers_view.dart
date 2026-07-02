import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/customer_controller.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/admin_sidebar.dart';
import '../widgets/admin_top_bar.dart';
import '../widgets/status_badge.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/helpers.dart';

class CustomersView extends StatelessWidget {
  const CustomersView({super.key});

  @override
  Widget build(BuildContext context) {
    final customerController = Get.find<CustomerController>();

    return Scaffold(
      drawer: ResponsiveLayout.isDesktop(context) ? null : const Drawer(child: AdminSidebar(activeRoute: AppRoutes.CUSTOMERS)),
      body: Row(
        children: [
          if (ResponsiveLayout.isDesktop(context)) const AdminSidebar(activeRoute: AppRoutes.CUSTOMERS),
          Expanded(
            child: Scaffold(
              appBar: AdminTopBar(title: 'Customer Directory', showDrawerButton: !ResponsiveLayout.isDesktop(context)),
              body: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Card(
                  child: Obx(() {
                    final cList = customerController.customers;
                    if (cList.isEmpty) {
                      return const Center(child: Text('No customers found.'));
                    }
                    return SingleChildScrollView(
                      child: SizedBox(
                        width: double.infinity,
                        child: DataTable(
                          columns: const [
                            DataColumn(label: Text('Customer Name')),
                            DataColumn(label: Text('Email Address')),
                            DataColumn(label: Text('Phone Contact')),
                            DataColumn(label: Text('Orders Fulfilled')),
                            DataColumn(label: Text('Total Contribution')),
                            DataColumn(label: Text('Access Status')),
                          ],
                          rows: cList.map((c) => DataRow(
                            cells: [
                              DataCell(Text(c.name, style: const TextStyle(fontWeight: FontWeight.bold))),
                              DataCell(Text(c.email)),
                              DataCell(Text(c.phone)),
                              DataCell(Text(c.totalOrders.toString())),
                              DataCell(Text(Helpers.formatPrice(c.totalSpent))),
                              DataCell(StatusBadge(status: c.status)),
                            ],
                          )).toList(),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
