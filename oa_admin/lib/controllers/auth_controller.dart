import 'package:get/get.dart';
import '../data/models/admin_user_model.dart';
import '../core/routes/app_routes.dart';

class AuthController extends GetxController {
  final isLoggedIn = false.obs;
  final adminUser = Rxn<AdminUserModel>();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Default mock admin
    adminUser.value = AdminUserModel(
      uid: 'adm_1',
      name: 'Sarah Connor',
      email: 'admin@shopelegant.com',
      role: 'Super Administrator',
      avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
    );
  }

  void login(String email, String password) async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 1000));
    isLoggedIn.value = true;
    adminUser.value = AdminUserModel(
      uid: 'adm_1',
      name: 'Sarah Connor',
      email: email,
      role: 'Super Administrator',
      avatarUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100',
    );
    isLoading.value = false;
    Get.offAllNamed(AppRoutes.DASHBOARD);
  }

  void logout() {
    isLoggedIn.value = false;
    adminUser.value = null;
    Get.offAllNamed(AppRoutes.LOGIN);
  }
}
