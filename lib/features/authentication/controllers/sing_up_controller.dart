import 'dart:developer';

import 'package:al_sultan_ecommerce/core/services/network_caller.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_urls.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../../core/common/styles/app_snackbar.dart';
import '../../../core/utils/constants/app_texts.dart';
import '../presentation/screens/otp_screen.dart';

class SingUpController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  var isAgreed = false.obs;
  var isPasswordVisible = true.obs;
  var isConfirmPasswordVisible = true.obs;

  RxBool isLoading = false.obs;
  final signUpFormKey = GlobalKey<FormState>();

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  Future<void> completeRegistration(String role, arguments) async {
    final email = emailController.text.trim();
    final name = nameController.text.trim();
    final password = passwordController.text.trim();
    final phone = phoneController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    if (email.isEmpty ||
        name.isEmpty ||
        password.isEmpty ||
        phone.isEmpty ||
        confirmPassword.isEmpty) {
      AppSnackBar.showError(AppText.pleaseFillAllFields.tr);
      isLoading.value = false;
      return;
    }

    if (password != confirmPassword) {
      AppSnackBar.showError(AppText.passwordsDoNotMatch.tr);
      isLoading.value = false;
      return;
    }

    final Map<String, dynamic> bodyMap = {
      "email": email,
      "password": password,
      "name": name,
      "role": role,
      "phone": phone,
    };

    try {
      isLoading.value = true;

      final response = await NetworkCaller().postRequest(
        AppUrls.createUser,
        body: bodyMap,
      );

      if (response.isSuccess) {
        final responseData = response.responseData;
        String userID = responseData['data']['id'] ?? "";
        String type = responseData['data']['type'] ?? "";
        AppSnackBar.showSuccess(AppText.otpSentToMail.tr);
        Get.offAll(
          () => OtpScreen(type: type, userId: userID),
          arguments: arguments,
        );
      } else if (response.statusCode == 409) {
        AppSnackBar.showError(AppText.emailExist.tr);
      } else {
        AppSnackBar.showError(AppText.failedToCreateAccount.tr);
      }
    } catch (e) {
      log("Exception: $e");
      AppSnackBar.showError(AppText.registrationError.tr);
    } finally {
      isLoading.value = false;
    }
  }
}
