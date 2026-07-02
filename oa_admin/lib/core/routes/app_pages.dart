import 'package:get/get.dart';
import 'app_routes.dart';
import '../../views/auth/login_view.dart';
import '../../views/dashboard/dashboard_overview_view.dart';
import '../../views/products/product_management_view.dart';
import '../../views/products/add_product_view.dart';
import '../../views/products/edit_product_view.dart';
import '../../views/products/product_detail_view.dart';
import '../../views/orders/order_management_view.dart';
import '../../views/orders/order_detail_view.dart';
import '../../views/customers/customers_view.dart';
import '../../views/settings/settings_view.dart';

class AppPages {
  static const INITIAL = AppRoutes.LOGIN;

  static final routes = [
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginView(),
    ),
    GetPage(
      name: AppRoutes.DASHBOARD,
      page: () => const DashboardOverviewView(),
    ),
    GetPage(
      name: AppRoutes.PRODUCTS,
      page: () => const ProductManagementView(),
    ),
    GetPage(
      name: AppRoutes.PRODUCT_ADD,
      page: () => const AddProductView(),
    ),
    GetPage(
      name: AppRoutes.PRODUCT_EDIT,
      page: () => const EditProductView(),
    ),
    GetPage(
      name: AppRoutes.PRODUCT_DETAIL,
      page: () => const ProductDetailView(),
    ),
    GetPage(
      name: AppRoutes.ORDERS,
      page: () => const OrderManagementView(),
    ),
    GetPage(
      name: AppRoutes.ORDER_DETAIL,
      page: () => const OrderDetailView(),
    ),
    GetPage(
      name: AppRoutes.CUSTOMERS,
      page: () => const CustomersView(),
    ),
    GetPage(
      name: AppRoutes.SETTINGS,
      page: () => const SettingsView(),
    ),
  ];
}
