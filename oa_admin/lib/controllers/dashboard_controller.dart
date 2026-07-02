import 'package:get/get.dart';
import 'product_controller.dart';
import 'order_controller.dart';
import 'customer_controller.dart';
import '../data/models/kpi_model.dart';

class DashboardController extends GetxController {
  final productController = Get.find<ProductController>();
  final orderController = Get.find<OrderController>();
  final customerController = Get.find<CustomerController>();

  final kpis = <KpiModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    updateKPIs();
    
    // Listen to changes in controllers to update KPIs dynamically
    ever(orderController.orders, (_) => updateKPIs());
    ever(productController.products, (_) => updateKPIs());
  }

  void updateKPIs() {
    final orders = orderController.orders;
    final products = productController.products;

    double totalSales = orders
        .where((o) => o.orderStatus != 'Cancelled' && o.paymentStatus == 'Paid')
        .fold(0.0, (sum, o) => sum + o.totalAmount);
    
    int pendingCount = orders.where((o) => o.orderStatus == 'Pending').length;
    int deliveredCount = orders.where((o) => o.orderStatus == 'Delivered').length;
    int lowStockCount = products.where((p) => p.stock > 0 && p.stock <= 5).length;

    kpis.assignAll([
      KpiModel(
        title: 'Total Sales',
        value: '\$' + totalSales.toStringAsFixed(2),
        percentageChange: 12.5,
        isPositive: true,
        subtitle: 'from last month',
      ),
      KpiModel(
        title: 'Total Orders',
        value: orders.length.toString(),
        percentageChange: 8.2,
        isPositive: true,
        subtitle: 'orders volume',
      ),
      KpiModel(
        title: 'Pending Orders',
        value: pendingCount.toString(),
        percentageChange: -5.0,
        isPositive: false,
        subtitle: 'awaiting processing',
      ),
      KpiModel(
        title: 'Delivered Orders',
        value: deliveredCount.toString(),
        percentageChange: 14.2,
        isPositive: true,
        subtitle: 'fulfilled orders',
      ),
      KpiModel(
        title: 'Total Products',
        value: products.length.toString(),
        percentageChange: 2.1,
        isPositive: true,
        subtitle: 'catalog size',
      ),
      KpiModel(
        title: 'Low Stock Items',
        value: lowStockCount.toString(),
        percentageChange: 10.0,
        isPositive: false,
        subtitle: 'require attention',
      ),
    ]);
  }
}
