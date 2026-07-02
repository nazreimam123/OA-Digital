import 'package:get/get.dart';
import '../data/models/admin_user_model.dart';
import '../core/routes/app_routes.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  final isLoggedIn = false.obs;
  final adminUser = Rxn<AdminUserModel>();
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
        _loadAdminProfile(session.user.id, session.user.email ?? '');
      } else {
        _loadMockAdmin();
      }
    } else {
      _loadMockAdmin();
    }
  }

  void _loadMockAdmin() {
    adminUser.value = AdminUserModel(
      uid: 'adm_1',
      name: 'Sarah Connor',
      email: 'admin@shopelegant.com',
      role: 'Super Administrator',
      avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
    );
  }

  Future<void> _loadAdminProfile(String userId, String defaultEmail) async {
    try {
      final data = await Supabase.instance.client
          .from('profiles')
          .select()
          .eq('id', userId)
          .single();
      
      final String userRole = data['role'] ?? 'customer';
      if (userRole != 'admin' && userRole != 'super_admin') {
        throw 'Access denied: Administrators only.';
      }

      adminUser.value = AdminUserModel(
        uid: userId,
        name: data['name'] ?? 'Admin User',
        email: data['email'] ?? defaultEmail,
        role: userRole == 'super_admin' ? 'Super Administrator' : 'Administrator',
        avatarUrl: data['avatar_url'] ?? 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
      );
      isLoggedIn.value = true;
    } catch (e) {
      _loadMockAdmin();
    }
  }

  void login(String email, String password) async {
    isLoading.value = true;
    try {
      if (_useSupabase) {
        final response = await Supabase.instance.client.auth.signInWithPassword(
          email: email,
          password: password,
        );
        if (response.user != null) {
          // Fetch and verify role
          final data = await Supabase.instance.client
              .from('profiles')
              .select()
              .eq('id', response.user!.id)
              .single();
          
          final String userRole = data['role'] ?? 'customer';
          if (userRole != 'admin' && userRole != 'super_admin') {
            await Supabase.instance.client.auth.signOut();
            throw 'Access denied: Administrators only.';
          }

          adminUser.value = AdminUserModel(
            uid: response.user!.id,
            name: data['name'] ?? 'Admin User',
            email: data['email'] ?? email,
            role: userRole == 'super_admin' ? 'Super Administrator' : 'Administrator',
            avatarUrl: data['avatar_url'] ?? 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
          );
          isLoggedIn.value = true;
        }
      } else {
        await Future.delayed(const Duration(milliseconds: 1000));
        isLoggedIn.value = true;
        adminUser.value = AdminUserModel(
          uid: 'adm_1',
          name: 'Sarah Connor',
          email: email,
          role: 'Super Administrator',
          avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
        );
      }
      Get.offAllNamed(AppRoutes.DASHBOARD);
    } catch (e) {
      Get.snackbar('Auth Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  void logout() async {
    if (_useSupabase) {
      try {
        await Supabase.instance.client.auth.signOut();
      } catch (_) {}
    }
    isLoggedIn.value = false;
    adminUser.value = null;
    Get.offAllNamed(AppRoutes.LOGIN);
  }
}
