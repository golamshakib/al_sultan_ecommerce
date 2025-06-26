import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:al_sultan_ecommerce/core/utils/constants/enums.dart';
import 'package:al_sultan_ecommerce/features/authentication/presentation/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../core/common/styles/app_snackbar.dart';
import '../../../core/services/network_caller.dart';
import '../../../core/utils/constants/app_texts.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/logging/logger.dart';
import '../presentation/screens/location_screen.dart';
import '../presentation/screens/reset_password_screen.dart';

class OtpController extends GetxController {
  final String userId;
  final otpController = TextEditingController();

  final RxBool isResendEnabled = false.obs;
  final RxString accessToken = ''.obs;
  final RxBool isLoading = false.obs;
  final RxInt start = 30.obs;
  final RxBool isProcessing = false.obs;
  Timer? timer;

  OtpController({required this.userId});

  @override
  void onInit() {
    super.onInit();
    log('OtpController initialized with userId: $userId');
    startTimer();
    resetState();
  }

  @override
  void onClose() {
    log('OtpController closed');
    timer?.cancel();
    otpController.dispose();
    super.onClose();
  }

  void resetState() {
    log('Resetting state for userId: $userId');
    otpController.clear();
    startTimer();
  }

  void startTimer() {
    log('Starting timer for userId: $userId');
    isResendEnabled.value = false;
    start.value = 30;
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (start.value <= 0) {
        log('Timer completed, setting isResendEnabled to true');
        isResendEnabled.value = true;
        timer.cancel();
      } else {
        start.value--;
        log('Timer tick: ${start.value} seconds remaining');
      }
    });
  }

  Future<void> resendOtp() async {
    log('Resending OTP for userId: $userId');
    isLoading.value = true;

    try {
      final response = await NetworkCaller().postRequest(
        AppUrls.resendOTP,
        body: {'userId': userId},
      );

      log("Response is $response");

      if (response.isSuccess) {
        log('OTP resent successfully');
        AppSnackBar.showSuccess(AppText.otpResentSuccess.tr);
        resetState();
      } else {
        final message = AppText.failedToResendOtp.tr;
        log('OTP resend failed: $message');
        AppSnackBar.showError(message);
      }
    } on TimeoutException {
      log('OTP resend timed out');
      AppSnackBar.showError(AppText.requestTimedOut.tr);
    } catch (e) {
      log('Error resending OTP: $e');
      AppLoggerHelper.error('Error resending OTP: $e');
      AppSnackBar.showError(AppText.errorResendingOtp.tr);
    } finally {
      isLoading.value = false;
      log('isLoading set to false');
    }
  }

  Future<void> verifyOTP(String type, Role arguments) async {
    final otp = otpController.text.trim();

    if (otp.isEmpty) {
      AppSnackBar.showError(AppText.pleaseEnterOtp.tr);
      return;
    }

    if (otp.length != 6 || int.tryParse(otp) == null) {
      AppSnackBar.showError(AppText.otpInvalid.tr);
      return;
    }

    isLoading.value = true;

    final requestBody = {'otpCode': otp, 'userId': userId, 'type': type};

    try {
      final response = await http.post(
        Uri.parse(AppUrls.verifyOTP),
        body: jsonEncode(requestBody),
        headers: {'Content-Type': 'application/json'},
      );
      log('Response status code: $requestBody');
      log('Response status code: ${response.statusCode}');
      log('Response data: ${response.body}');

      // Parse response body
      final responseData = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 400) {
        AppSnackBar.showError(AppText.otpIncorrect.tr);
      } else if (response.statusCode == 408) {
        AppSnackBar.showError(AppText.otpExpired.tr);
      } else if (response.statusCode == 307) {
        String? accesstoken = responseData['data']['accessToken'];
        if (accesstoken != null) {
          log('Access token retrieved: $accesstoken');
          AppSnackBar.showSuccess(AppText.otpVerificationSuccess.tr);
          Get.offAll(
            () => LocationScreen(accesstoken: accesstoken),
            arguments: arguments,
          );
        } else {
          log('Access token not found in response');
          AppSnackBar.showError(AppText.failedToRetrieveAccessToken.tr);
        }
      } else if (response.statusCode == 308) {
        String? accesstoken = responseData['data']['accessToken'];
        if (accesstoken != null) {
          log('Access token retrieved: $accesstoken');
          AppSnackBar.showSuccess(AppText.otpVerificationSuccess.tr);
          Get.offAll(
            () => ResetPasswordScreen(accessToken: accesstoken),
            arguments: arguments,
          );
        } else {
          log('Access token not found in response');
          AppSnackBar.showError(AppText.failedToRetrieveAccessToken.tr);
        }
      } else if (response.statusCode == 200) {
        AppSnackBar.showSuccess(AppText.emailVerificationSuccess.tr);
        Get.offAll(() => LoginScreen(), arguments: arguments);
      } else {
        log(
          'Unexpected status code: ${response.statusCode}, responseData: ${response.body}',
        );
        AppSnackBar.showError(AppText.errorVerifyingOtp.tr);
      }
    } catch (e) {
      log('Error verifying OTP: $e');
      AppLoggerHelper.error('Error verifying OTP: $e');
      AppSnackBar.showError(AppText.errorVerifyingOtp.tr);
    } finally {
      isLoading.value = false;
    }
  }
}
