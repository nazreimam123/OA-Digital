import 'package:get/get.dart';
import '../data/models/order_model.dart';
import '../data/dummy_data/dummy_data.dart';

class OrderController extends GetxController {
  final orders = <OrderModel>[].obs;
  final filteredOrders = <OrderModel>[].obs;

  final searchQuery = ''.obs;
  final selectedStatus = 'All'.obs;

  final selectedOrder = Rxn<OrderModel>();

  @override
  void onInit() {
    super.onInit();
    orders.assignAll(dummyOrders);
    filteredOrders.assignAll(dummyOrders);
  }

  void updateOrderStatus(String id, String status) {
    int index = orders.indexWhere((o) => o.id == id);
    if (index != -1) {
      orders[index] = orders[index].copyWith(orderStatus: status);
      if (status == 'Delivered') {
        orders[index] = orders[index].copyWith(paymentStatus: 'Paid');
      }
      if (selectedOrder.value?.id == id) {
        selectedOrder.value = orders[index];
      }
      filterAndSearch();
      orders.refresh();
      Get.snackbar('Success', 'Order status updated to $status', snackPosition: SnackPosition.BOTTOM);
    }
  }

  void selectOrder(OrderModel order) {
    selectedOrder.value = order;
  }

  void filterByStatus(String status) {
    selectedStatus.value = status;
    filterAndSearch();
  }

  void searchOrders(String query) {
    searchQuery.value = query;
    filterAndSearch();
  }

  void filterAndSearch() {
    var result = orders.toList();
    if (selectedStatus.value != 'All') {
      result = result.where((o) => o.orderStatus == selectedStatus.value).toList();
    }
    if (searchQuery.value.isNotEmpty) {
      result = result.where((o) => 
        o.orderNumber.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
        o.customerName.toLowerCase().contains(searchQuery.value.toLowerCase())
      ).toList();
    }
    filteredOrders.assignAll(result);
  }
}
