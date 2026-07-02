import 'package:get/get.dart';
import 'auth_controller.dart';

class ProfileController extends GetxController {
  final authController = Get.find<AuthController>();

  void updateProfile({
    required String name,
    required String email,
    required String phone,
    required String address,
  }) {
    if (authController.user.value != null) {
      authController.user.value = authController.user.value!.copyWith(
        name: name,
        email: email,
        phone: phone,
        address: address,
      );
      Get.back();
      Get.snackbar('Success', 'Profile updated successfully!', snackPosition: SnackPosition.BOTTOM);
    }
  }
}
