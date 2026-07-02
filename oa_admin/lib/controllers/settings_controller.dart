import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SettingsController extends GetxController {
  final adminNameController = TextEditingController(text: 'Sarah Connor');
  final adminEmailController = TextEditingController(text: 'admin@shopelegant.com');
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void saveSettings() {
    if (passwordController.text.isNotEmpty && passwordController.text != confirmPasswordController.text) {
      Get.snackbar('Error', 'Passwords do not match!', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }
    Get.snackbar('Success', 'Admin profile saved successfully!', snackPosition: SnackPosition.BOTTOM);
  }
}
