import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum SnackbarType { success, error, warning, info }

class CustomSnackbar {
  /// Base method to handle all snackbar types
  static void show({
    required String title,
    required String message,
    SnackbarType type = SnackbarType.success,
  }) {
    Color backgroundColor;
    IconData icon;

    switch (type) {
      case SnackbarType.success:
        backgroundColor = const Color(0xFF2E7D32);
        icon = Icons.check_circle_rounded;
        break;

      case SnackbarType.error:
        backgroundColor = const Color(0xFFD32F2F);
        icon = Icons.error_rounded;
        break;

      case SnackbarType.warning:
        backgroundColor = const Color(0xFFED6C02);
        icon = Icons.warning_rounded;
        break;

      case SnackbarType.info:
        backgroundColor = const Color(0xFF0288D1);
        icon = Icons.info_outline_rounded;
        break;
    }

    final context = Get.context;
    final screenWidth =
        context != null ? MediaQuery.sizeOf(context).width : Get.width;

    final bool isWebView = screenWidth >= 900;

    Get.snackbar(
      "",
      "",

      // Web/Desktop width control
      maxWidth: isWebView ? 430 : null,

      titleText: Text(
        title,
        style: TextStyle(
          fontSize: isWebView ? 15 : 16,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          letterSpacing: -0.4,
        ),
      ),

      messageText: Text(
        message,
        style: TextStyle(
          fontSize: isWebView ? 13.5 : 14,
          color: Colors.white.withValues(alpha: 0.9),
          height: 1.4,
        ),
      ),

      icon: Container(
        width: isWebView ? 38 : 28,
        height: isWebView ? 38 : 28,
        decoration: isWebView
            ? BoxDecoration(
                // color: Colors.white.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(12),
              )
            : null,
        child: Icon(icon, color: Colors.white, size: isWebView ? 22 : 28),
      ),

      shouldIconPulse: false,

      snackPosition: SnackPosition.TOP,
      snackStyle: SnackStyle.FLOATING,

      // Mobile same, web modern top-right
      margin: isWebView
          ? const EdgeInsets.only(top: 28, right: 32)
          : const EdgeInsets.symmetric(horizontal: 16, vertical: 20),

      padding: isWebView
          ? const EdgeInsets.symmetric(horizontal: 18, vertical: 16)
          : const EdgeInsets.symmetric(horizontal: 20, vertical: 16),

      borderRadius: isWebView ? 18 : 16,

      backgroundColor: backgroundColor,

      borderColor: isWebView ? Colors.white.withValues(alpha: 0.12) : null,
      borderWidth: isWebView ? 1 : 0,

      barBlur: isWebView ? 18 : 20,

      boxShadows: [
        BoxShadow(
          color: backgroundColor.withValues(alpha: isWebView ? 0.28 : 0.3),
          blurRadius: isWebView ? 28 : 20,
          offset: Offset(0, isWebView ? 14 : 10),
        ),
      ],

      animationDuration: const Duration(milliseconds: 400),
      forwardAnimationCurve: Curves.easeOutCubic,
      reverseAnimationCurve: Curves.easeInCubic,

      duration: const Duration(seconds: 4),
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
    );
  }

  static void success({required String title, required String message}) {
    show(title: title, message: message, type: SnackbarType.success);
  }

  static void error({required String title, required String message}) {
    show(title: title, message: message, type: SnackbarType.error);
  }

  static void warning({required String title, required String message}) {
    show(title: title, message: message, type: SnackbarType.warning);
  }

  static void info({required String title, required String message}) {
    show(title: title, message: message, type: SnackbarType.info);
  }
}
