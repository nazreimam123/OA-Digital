import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/dashboard_controller.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/order_controller.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/admin_sidebar.dart';
import '../widgets/admin_top_bar.dart';
import '../widgets/kpi_card.dart';
import '../widgets/dashboard_card.dart';
import '../widgets/status_badge.dart';
import '../../core/routes/app_routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/helpers.dart';

class DashboardOverviewView extends StatelessWidget {
  const DashboardOverviewView({super.key});

  @override
  Widget build(BuildContext context) {
    final dashboardController = Get.find<DashboardController>();
    final productController = Get.find<ProductController>();
    final orderController = Get.find<OrderController>();

    const sidebar = AdminSidebar(activeRoute: AppRoutes.DASHBOARD);

    return Scaffold(
      // drawer: ResponsiveLayout.isDesktop(context)
      //     ? null
      //     : const Drawer(child: AdminSidebar(activeRoute: AppRoutes.DASHBOARD)),
      body: Row(
        children: [
          if (ResponsiveLayout.isDesktop(context)) sidebar,
          Expanded(
            child: Scaffold(
              drawer: ResponsiveLayout.isDesktop(context)
                  ? null
                  : const Drawer(
                      child: AdminSidebar(activeRoute: AppRoutes.DASHBOARD),
                    ),
              appBar: AdminTopBar(
                  title: 'Overview Dashboard',
                  showDrawerButton: !ResponsiveLayout.isDesktop(context)),
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Dynamic KPI Grid
                    Obx(() {
                      final gridCount = ResponsiveLayout.isMobile(context)
                          ? 1
                          : (ResponsiveLayout.isTablet(context) ? 2 : 3);
                      return GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: gridCount,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 1.8,
                        ),
                        itemCount: dashboardController.kpis.length,
                        itemBuilder: (context, index) {
                          final kpi = dashboardController.kpis[index];
                          IconData icon;
                          switch (index) {
                            case 0:
                              icon = Icons.payments_outlined;
                              break;
                            case 1:
                              icon = Icons.receipt_long;
                              break;
                            case 2:
                              icon = Icons.hourglass_empty;
                              break;
                            case 3:
                              icon = Icons.verified_outlined;
                              break;
                            case 4:
                              icon = Icons.inventory_2_outlined;
                              break;
                            case 5:
                              icon = Icons.warning_amber_outlined;
                              break;
                            default:
                              icon = Icons.trending_up;
                          }
                          return KpiCard(
                            title: kpi.title,
                            value: kpi.value,
                            percentageChange: kpi.percentageChange,
                            isPositive: kpi.isPositive,
                            subtitle: kpi.subtitle,
                            icon: icon,
                          );
                        },
                      );
                    }),
                    const SizedBox(height: 24),

                    // Main charts or summaries
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Column: Recent Orders
                        Expanded(
                          flex: 2,
                          child: DashboardCard(
                            title: 'Recent Orders',
                            action: TextButton(
                              onPressed: () => Get.toNamed(AppRoutes.ORDERS),
                              child: const Text('View All',
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                            ),
                            child: Obx(() {
                              final orders =
                                  orderController.orders.take(5).toList();
                              if (orders.isEmpty) {
                                return const Center(
                                    child: Text('No orders recorded.'));
                              }
                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: DataTable(
                                  columnSpacing: 24,
                                  columns: const [
                                    DataColumn(
                                        label: Text('Order ID',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold))),
                                    DataColumn(
                                        label: Text('Customer',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold))),
                                    DataColumn(
                                        label: Text('Amount',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold))),
                                    DataColumn(
                                        label: Text('Status',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold))),
                                  ],
                                  rows: orders
                                      .map((o) => DataRow(
                                            cells: [
                                              DataCell(Text(o.orderNumber,
                                                  style: const TextStyle(
                                                      fontFamily: 'Courier',
                                                      fontWeight:
                                                          FontWeight.bold))),
                                              DataCell(Text(o.customerName)),
                                              DataCell(Text(
                                                  Helpers.formatPrice(
                                                      o.totalAmount),
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color:
                                                          AppColors.primary))),
                                              DataCell(StatusBadge(
                                                  status: o.orderStatus)),
                                            ],
                                          ))
                                      .toList(),
                                ),
                              );
                            }),
                          ),
                        ),

                        // Right Column: Top Selling Products
                        if (ResponsiveLayout.isDesktop(context)) ...[
                          const SizedBox(width: 24),
                          Expanded(
                            flex: 1,
                            child: DashboardCard(
                              title: 'Top Selling Products',
                              child: Obx(() {
                                final pList =
                                    productController.products.take(4).toList();
                                return ListView.separated(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: pList.length,
                                  separatorBuilder: (context, index) =>
                                      const Divider(height: 20),
                                  itemBuilder: (context, index) {
                                    final p = pList[index];
                                    return Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(6),
                                          child: Image.network(p.imageUrl,
                                              width: 44,
                                              height: 44,
                                              fit: BoxFit.cover),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(p.name,
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 13),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis),
                                              Text(
                                                  p.categoryId
                                                      .replaceAll('cat_', '')
                                                      .capitalizeFirst!,
                                                  style: const TextStyle(
                                                      color:
                                                          AppColors.textLight,
                                                      fontSize: 10)),
                                            ],
                                          ),
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(Helpers.formatPrice(p.price),
                                                style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 13,
                                                    color: AppColors.primary)),
                                            Text('${p.stock} units left',
                                                style: TextStyle(
                                                    color: p.stock <= 5
                                                        ? AppColors.danger
                                                        : AppColors.success,
                                                    fontSize: 10,
                                                    fontWeight:
                                                        FontWeight.bold)),
                                          ],
                                        )
                                      ],
                                    );
                                  },
                                );
                              }),
                            ),
                          ),
                        ]
                      ],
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
