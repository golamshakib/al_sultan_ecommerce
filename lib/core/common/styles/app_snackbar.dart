import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'custom_text.dart';

class AppSnackBar {
  static void showError(String message, {String? title}) {
    Get.snackbar(
      title ?? AppText.error.tr, // Translate inside the method
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.red.withAlpha(230),
      colorText: Colors.white,
      borderRadius: 10.0,
      margin: const EdgeInsets.all(10.0),
      padding: const EdgeInsets.all(15.0),
      duration: const Duration(seconds: 3),
      icon: Icon(Icons.error_outline, color: Colors.white, size: 30.sp),
      isDismissible: true,
      snackStyle: SnackStyle.FLOATING,
      titleText: CustomText(
        text: title ?? AppText.error.tr, // Use translated value
        fontSize: 16.sp,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      messageText: CustomText(
        text: message,
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  static void showSuccess(String message, {String? title}) {
    Get.snackbar(
      title ?? AppText.success.tr, // Translate inside the method
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.green.withAlpha(230),
      colorText: Colors.white,
      borderRadius: 10.0,
      margin: const EdgeInsets.all(10.0),
      padding: const EdgeInsets.all(15.0),
      duration: const Duration(seconds: 3),
      icon: Icon(Icons.check_circle_outline, color: Colors.white, size: 30.sp),
      isDismissible: true,
      snackStyle: SnackStyle.FLOATING,
      titleText: CustomText(
        text: title ?? AppText.success.tr, // Use translated value
        fontSize: 16.sp,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      messageText: CustomText(
        text: message,
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }
}
