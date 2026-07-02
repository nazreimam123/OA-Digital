import 'package:get/get.dart';
import '../data/models/customer_model.dart';
import '../data/dummy_data/dummy_data.dart';

class CustomerController extends GetxController {
  final customers = <CustomerModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    customers.assignAll(dummyCustomers);
  }
}
