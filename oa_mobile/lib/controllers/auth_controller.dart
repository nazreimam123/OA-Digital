import 'package:get/get.dart';
import 'package:shopping_mobile_app/data/models/user_model.dart';
import '../core/routes/app_routes.dart';

class AuthController extends GetxController {
  final isLoggedIn = false.obs;
  final user = Rxn<UserModel>();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Prepopulate a mock user
    user.value = UserModel(
      uid: 'user_99',
      name: 'John Doe',
      email: 'john.doe@example.com',
      phone: '+1 (555) 019-2834',
      address: '128 Elegant Avenue, San Francisco, CA',
    );
  }

  void login(String email, String password) async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 800));
    isLoggedIn.value = true;
    user.value = UserModel(
      uid: 'user_99',
      name: 'John Doe',
      email: email,
      phone: '+1 (555) 019-2834',
      address: '128 Elegant Avenue, San Francisco, CA',
    );
    isLoading.value = false;
    Get.offAllNamed(AppRoutes.HOME_NAVIGATION);
  }

  void register(String name, String email, String password) async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 800));
    isLoggedIn.value = true;
    user.value = UserModel(
      uid: 'user_100',
      name: name,
      email: email,
      phone: '+1 (555) 234-5678',
      address: 'No Address Saved yet',
    );
    isLoading.value = false;
    Get.offAllNamed(AppRoutes.HOME_NAVIGATION);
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

  void logout() {
    isLoggedIn.value = false;
    user.value = null;
    Get.offAllNamed(AppRoutes.LOGIN);
  }
}
