import 'package:al_sultan_ecommerce/features/authentication/presentation/screens/otp_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/common/styles/app_snackbar.dart';
import '../../../core/services/network_caller.dart';
import '../../../core/utils/constants/app_texts.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/logging/logger.dart';

class ForgetPasswordController extends GetxController {
  final emailController = TextEditingController();
  RxBool isLoading = false.obs;
  String? token;

  Future<void> forgetPassword(arguments) async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      AppSnackBar.showError(AppText.pleaseEnterEmail.tr);
      return;
    }

    final Map<String, dynamic> requestBody = {'email': email};

    try {
      isLoading.value = true;
      final response = await NetworkCaller().postRequest(
        AppUrls.forgotPassword,
        body: requestBody,
      );

      if (response.statusCode == 200) {
        // Store hexCode from response
        final responseData = response.responseData;
        String userID = responseData['data']['id'] ?? "";
        String type = responseData['data']['type'] ?? "";
        AppSnackBar.showSuccess(AppText.otpSentToMail.tr);
        Get.offAll(
          () => OtpScreen(userId: userID, type: type),
          arguments: arguments,
        );
      } else if (response.statusCode == 400) {
        String errorMessage = AppText.emailNotExist.tr;
        AppSnackBar.showError(errorMessage);
      }
    } catch (e) {
      AppLoggerHelper.error('Error: $e');
      AppSnackBar.showError(AppText.errorProcessingRequest.tr);
      return;
    } finally {
      isLoading.value = false;
    }
  }
}
