import 'package:get/get.dart';
import '../data/models/order_model.dart';
import '../data/models/order_item_model.dart';
import '../data/dummy_data/dummy_data.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class OrderController extends GetxController {
  final orders = <OrderModel>[].obs;
  final filteredOrders = <OrderModel>[].obs;

  final searchQuery = ''.obs;
  final selectedStatus = 'All'.obs;

  final selectedOrder = Rxn<OrderModel>();

  RealtimeChannel? _ordersChannel;
  RealtimeChannel? _orderItemsChannel;

  bool get _useSupabase {
    try {
      Supabase.instance.client;
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadOrders();
    _setupRealtime();
  }

  void _setupRealtime() {
    if (!_useSupabase) return;
    try {
      _ordersChannel = Supabase.instance.client
          .channel('public:orders:admin')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'orders',
            callback: (payload) {
              loadOrders();
            },
          );
      _ordersChannel!.subscribe();

      _orderItemsChannel = Supabase.instance.client
          .channel('public:order_items:admin')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'order_items',
            callback: (payload) {
              loadOrders();
            },
          );
      _orderItemsChannel!.subscribe();
    } catch (_) {}
  }

  @override
  void onClose() {
    if (_ordersChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_ordersChannel!);
      } catch (_) {}
    }
    if (_orderItemsChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_orderItemsChannel!);
      } catch (_) {}
    }
    super.onClose();
  }

  void loadOrders() async {
    if (_useSupabase) {
      try {
        final data = await Supabase.instance.client
            .from('orders')
            .select('*, profiles(*), order_items(*, products(*))')
            .order('created_at', ascending: false);

        final List<OrderModel> parsedOrders = (data as List).map((json) {
          final profile = json['profiles'] as Map<String, dynamic>?;
          final itemsList = json['order_items'] as List? ?? [];
          final items = itemsList.map((item) {
            final prodJson = item['products'] as Map<String, dynamic>?;
            return OrderItemModel(
              productId: (item['product_id'] as String?) ?? (prodJson?['id'] as String? ?? ''),
              productName: (prodJson?['name'] as String?) ?? 'Unknown Product',
              imageUrl: (prodJson?['image_url'] as String?) ?? '',
              price: (item['price'] as num?)?.toDouble() ?? 0.0,
              quantity: item['quantity'] as int? ?? 1,
            );
          }).toList();

          return OrderModel(
            id: json['id'] as String,
            orderNumber: json['order_number'] as String,
            customerName: profile != null ? profile['name'] as String : 'Guest User',
            customerEmail: profile != null ? profile['email'] as String : 'No Email',
            customerPhone: profile != null ? profile['phone'] as String? ?? 'N/A' : 'N/A',
            shippingAddress: json['shipping_address'] as String? ?? 'No Address',
            paymentMethod: json['payment_method'] as String? ?? 'Credit Card',
            paymentStatus: json['payment_status'] as String? ?? 'Pending',
            orderStatus: _dbToUiStatus(json['status'] as String? ?? 'Pending'),
            totalAmount: (json['total_amount'] as num?)?.toDouble() ?? 0.0,
            createdAt: DateTime.parse(json['created_at'] as String),
            items: items,
          );
        }).toList();

        final selectedId = selectedOrder.value?.id;
        orders.assignAll(parsedOrders);
        filteredOrders.assignAll(parsedOrders);
        filterAndSearch();

        if (selectedId != null) {
          OrderModel? updatedSelectedOrder;
          for (final order in parsedOrders) {
            if (order.id == selectedId) {
              updatedSelectedOrder = order;
              break;
            }
          }
          if (updatedSelectedOrder != null) {
            selectedOrder.value = updatedSelectedOrder;
          }
        }
      } catch (e) {
        _loadMockOrders();
      }
    } else {
      _loadMockOrders();
    }
  }

  void _loadMockOrders() {
    orders.assignAll(dummyOrders);
    filteredOrders.assignAll(dummyOrders);
  }

  void updateOrderStatus(String id, String status) async {
    if (_useSupabase) {
      try {
        final Map<String, dynamic> updates = {
          'status': _uiToDbStatus(status)
        };
        if (status == 'Delivered') {
          updates['payment_status'] = 'Paid';
        }
        await Supabase.instance.client
            .from('orders')
            .update(updates)
            .eq('id', id);

        int index = orders.indexWhere((o) => o.id == id);
        if (index != -1) {
          orders[index] = orders[index].copyWith(
            orderStatus: status,
            paymentStatus: status == 'Delivered' ? 'Paid' : orders[index].paymentStatus,
          );
          if (selectedOrder.value?.id == id) {
            selectedOrder.value = orders[index];
          }
        }
      } catch (e) {
        Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
        return;
      }
    } else {
      int index = orders.indexWhere((o) => o.id == id);
      if (index != -1) {
        orders[index] = orders[index].copyWith(orderStatus: status);
        if (status == 'Delivered') {
          orders[index] = orders[index].copyWith(paymentStatus: 'Paid');
        }
        if (selectedOrder.value?.id == id) {
          selectedOrder.value = orders[index];
        }
      }
    }

    filterAndSearch();
    orders.refresh();
    Get.snackbar('Success', 'Order status updated to $status', snackPosition: SnackPosition.BOTTOM);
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

  String _uiToDbStatus(String status) {
    return status == 'Out for Delivery' ? 'OutForDelivery' : status;
  }

  String _dbToUiStatus(String status) {
    return status == 'OutForDelivery' ? 'Out for Delivery' : status;
  }
}
