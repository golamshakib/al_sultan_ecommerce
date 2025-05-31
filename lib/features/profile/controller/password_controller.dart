import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/common/styles/app_snackbar.dart';
// import '../../../core/services/Auth_service.dart';
// import '../../../core/services/network_caller.dart';
// import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/logging/logger.dart';

class PasswordController extends GetxController {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController currentPasswordController =
      TextEditingController();

  var isOldPasswordVisible = true.obs;
  var isNewPasswordVisible = true.obs;
  var isConfirmPasswordVisible = true.obs;

  RxBool isLoading = false.obs;

  void toggleOldPasswordVisibility() {
    isOldPasswordVisible.value = !isOldPasswordVisible.value;
  }

  void toggleNewPasswordVisibility() {
    isNewPasswordVisible.value = !isNewPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  Future<void> changePassword() async {
    try {
      // Validate fields
      if (currentPasswordController.text.isEmpty ||
          newPasswordController.text.isEmpty ||
          confirmPasswordController.text.isEmpty) {
        AppSnackBar.showError("Please fill all fields");
        return;
      }
      if (newPasswordController.text == currentPasswordController.text) {
        AppSnackBar.showError("Your Old & New Password Same. Change Password");
        return;
      }

      if (newPasswordController.text != confirmPasswordController.text) {
        AppSnackBar.showError("Passwords do not match");
        return;
      }

      if (newPasswordController.text.length < 6) {
        AppSnackBar.showError("Password must be at least 6 characters");
        return;
      }

      isLoading.value = true;

      // final Map<String, dynamic> requestBody = {
      //   "currentPass": currentPasswordController.text.trim(),
      //   "newPass": newPasswordController.text.trim(),
      // };

      // final response = await NetworkCaller().putRequest(
      //   AppUrls.updatePassword,
      //   body: requestBody,
      //   token: "Bearer ${AuthService.token}",
      // );

      // if (response.isSuccess) {
      //   Get.back();
      //   AppSnackBar.showSuccess("Password updated successfully");
      // } else {
      //   AppSnackBar.showError(response.errorMessage);
      // }
    } catch (e) {
      AppLoggerHelper.error('Password change error: $e');
      AppSnackBar.showError("An error occurred while changing password");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    currentPasswordController.dispose();
    super.onClose();
  }
}
