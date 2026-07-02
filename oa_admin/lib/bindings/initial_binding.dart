import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/product_controller.dart';
import '../controllers/order_controller.dart';
import '../controllers/customer_controller.dart';
import '../controllers/settings_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController(), permanent: true);
    Get.put(ProductController(), permanent: true);
    Get.put(OrderController(), permanent: true);
    Get.put(CustomerController(), permanent: true);
    Get.put(DashboardController(), permanent: true);
    Get.lazyPut(() => SettingsController());
  }
}
