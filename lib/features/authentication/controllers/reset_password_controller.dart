import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/common/styles/app_snackbar.dart';
import '../../../core/services/network_caller.dart';
import '../../../core/utils/constants/app_texts.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../presentation/screens/login_screen.dart';

class ResetPasswordController extends GetxController {
  final confirmPasswordController = TextEditingController();
  final passwordController = TextEditingController();

  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;
  final isLoading = false.obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  Future<void> resetPassword(String token, arguments) async {
    try {
      if (!formKey.currentState!.validate()) {
        log('Form validation failed');
        return;
      }

      final newPassword = passwordController.text.trim();
      final confirmPassword = confirmPasswordController.text.trim();

      if (newPassword != confirmPassword) {
        AppSnackBar.showError(AppText.passwordsDoNotMatch.tr);
        return;
      }

      isLoading.value = true;
      log('Attempting password reset with token: $token');

      final response = await NetworkCaller()
          .postRequest(
            AppUrls.resetPassword,
            body: {'newPassword': newPassword},
            token: "Bearer $token",
          )
          .timeout(const Duration(seconds: 30));

      if (response.isSuccess) {
        AppSnackBar.showSuccess(AppText.passwordChangedSuccess.tr);
        Get.offAll(() => LoginScreen(), arguments: arguments);
      } else {
        AppSnackBar.showError(AppText.failedToResetPassword.tr);
      }
    } catch (e) {
      log('Reset password error: $e');
      AppSnackBar.showError(AppText.errorResettingPassword.tr);
    } finally {
      isLoading.value = false;
    }
  }
}
