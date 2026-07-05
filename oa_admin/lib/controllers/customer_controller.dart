import 'package:get/get.dart';
import '../data/models/customer_model.dart';
import '../data/dummy_data/dummy_data.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CustomerController extends GetxController {
  final customers = <CustomerModel>[].obs;

  RealtimeChannel? _profilesChannel;
  RealtimeChannel? _ordersChannel;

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
    loadCustomers();
    _setupRealtime();
  }

  void _setupRealtime() {
    if (!_useSupabase) return;
    try {
      _profilesChannel = Supabase.instance.client
          .channel('public:profiles:admin')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'profiles',
            callback: (payload) {
              loadCustomers();
            },
          );
      _profilesChannel!.subscribe();

      _ordersChannel = Supabase.instance.client
          .channel('public:orders:customer_stats')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'orders',
            callback: (payload) {
              loadCustomers();
            },
          );
      _ordersChannel!.subscribe();
    } catch (_) {}
  }

  @override
  void onClose() {
    if (_profilesChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_profilesChannel!);
      } catch (_) {}
    }
    if (_ordersChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_ordersChannel!);
      } catch (_) {}
    }
    super.onClose();
  }

  void loadCustomers() async {
    if (_useSupabase) {
      try {
        // Fetch profiles
        final profileData = await Supabase.instance.client
            .from('profiles')
            .select()
            .eq('role', 'customer');

        // Fetch all orders to compute stats
        final orderData = await Supabase.instance.client
            .from('orders')
            .select('user_id, total_amount');

        final List<CustomerModel> list = (profileData as List).map((json) {
          final String userId = json['id'] as String;
          final userOrders = (orderData as List).where((o) => o['user_id'] == userId).toList();
          final int orderCount = userOrders.length;
          final double spentAmount = userOrders.fold(0.0, (sum, o) => sum + ((o['total_amount'] as num?)?.toDouble() ?? 0.0));

          return CustomerModel(
            id: userId,
            name: json['name'] as String,
            email: json['email'] as String,
            phone: json['phone'] as String? ?? 'N/A',
            totalOrders: orderCount,
            totalSpent: spentAmount,
            status: 'Active',
          );
        }).toList();

        customers.assignAll(list);
      } catch (e) {
        _loadMockCustomers();
      }
    } else {
      _loadMockCustomers();
    }
  }

  void _loadMockCustomers() {
    customers.assignAll(dummyCustomers);
  }
}
