import 'package:get/get.dart';
import 'package:shopping_mobile_app/common/widget/snack_bar.dart';
import 'package:shopping_mobile_app/data/models/user_model.dart';
import '../core/routes/app_routes.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  final isLoggedIn = false.obs;
  final user = Rxn<UserModel>();
  final isLoading = false.obs;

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
    if (_useSupabase) {
      final session = Supabase.instance.client.auth.currentSession;
      if (session != null) {
        _loadUserProfile(session.user.id, session.user.email ?? '');
      } else {
        _loadMockUser();
      }
    } else {
      _loadMockUser();
    }
  }

  void _loadMockUser() {
    user.value = UserModel(
      uid: 'user_99',
      name: 'John Doe',
      email: 'john.doe@example.com',
      phone: '+1 (555) 019-2834',
      address: '128 Elegant Avenue, San Francisco, CA',
    );
  }

  RealtimeChannel? _profileChannel;

  void _setupProfileSubscription(String userId, String defaultEmail) {
    if (_profileChannel != null) return;
    if (!_useSupabase) return;

    try {
      _profileChannel = Supabase.instance.client
          .channel('public:profiles:user_$userId')
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: 'profiles',
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'id',
              value: userId,
            ),
            callback: (payload) {
              // Re-fetch profile data when updated in backend
              _loadUserProfile(userId, defaultEmail);
            },
          );
      _profileChannel!.subscribe();
    } catch (_) {}
  }

  Future<void> _loadUserProfile(String userId, String defaultEmail) async {
    try {
      final data = await Supabase.instance.client
          .from('profiles')
          .select()
          .eq('id', userId)
          .single();
      user.value = UserModel(
        uid: userId,
        name: data['name'] ?? 'No Name',
        email: data['email'] ?? defaultEmail,
        phone: data['phone'] ?? '',
        address: data['address'] ?? '',
      );
      isLoggedIn.value = true;
      _setupProfileSubscription(userId, defaultEmail);
    } catch (e) {
      _loadMockUser();
    }
  }

  void login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      CustomSnackbar.warning(
          title: 'Error', message: 'Please fill all required fields');
      return;
    }

    isLoading.value = true;
    try {
      if (_useSupabase) {
        final response = await Supabase.instance.client.auth.signInWithPassword(
          email: email,
          password: password,
        );
        if (response.user != null) {
          await _loadUserProfile(response.user!.id, email);
        }
      } else {
        await Future.delayed(const Duration(milliseconds: 800));
        isLoggedIn.value = true;
        user.value = UserModel(
          uid: 'user_99',
          name: 'John Doe',
          email: email,
          phone: '+1 (555) 019-2834',
          address: '128 Elegant Avenue, San Francisco, CA',
        );
      }
      Get.offAllNamed(AppRoutes.HOME_NAVIGATION);
    } catch (e) {
      CustomSnackbar.error(title: 'Auth Error', message: 'Something went wrong'
          // message: e.toString(),
          );
    } finally {
      isLoading.value = false;
    }
  }

  void register(String name, String email, String password) async {
    if (email.isEmpty || password.isEmpty || name.isEmpty) {
      CustomSnackbar.warning(
          title: 'Error', message: 'Please fill all required fields');
      return;
    }
    final existingUser = await Supabase.instance.client
        .from('profiles')
        .select('id, email')
        .eq('email', email)
        .maybeSingle();

    if (existingUser != null) {
      CustomSnackbar.warning(
        title: 'Email already exists',
        message: 'This email is already registered. Please login instead.',
      );
      return;
    }
    isLoading.value = true;
    try {
      if (_useSupabase) {
        final response = await Supabase.instance.client.auth.signUp(
          email: email,
          password: password,
          data: {
            'name': name,
          },
        );
        if (response.user != null) {
          await _loadUserProfile(response.user!.id, email);
        }
      } else {
        await Future.delayed(const Duration(milliseconds: 800));
        isLoggedIn.value = true;
        user.value = UserModel(
          uid: 'user_100',
          name: name,
          email: email,
          phone: '+1 (555) 234-5678',
          address: 'No Address Saved yet',
        );
      }
      Get.offAllNamed(AppRoutes.HOME_NAVIGATION);
    } catch (e) {
      CustomSnackbar.error(
          title: 'Auth Error',
          // message: e.toString(),
          message: 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  void loginAsGuest() {
    isLoggedIn.value = false;
    user.value = UserModel(
      uid: 'guest_user',
      name: 'Guest User',
      email: 'guest@example.com',
      phone: 'Not provided',
      address: 'Not provided',
    );
    Get.offAllNamed(AppRoutes.HOME_NAVIGATION);
  }

  void logout() async {
    if (_profileChannel != null) {
      try {
        await Supabase.instance.client.removeChannel(_profileChannel!);
      } catch (_) {}
      _profileChannel = null;
    }
    if (_useSupabase) {
      try {
        await Supabase.instance.client.auth.signOut();
      } catch (_) {}
    }
    isLoggedIn.value = false;
    user.value = null;
    Get.offAllNamed(AppRoutes.LOGIN);
  }

  @override
  void onClose() {
    if (_profileChannel != null) {
      try {
        Supabase.instance.client.removeChannel(_profileChannel!);
      } catch (_) {}
    }
    super.onClose();
  }
}
