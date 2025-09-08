import 'package:al_sultan_ecommerce/core/common/styles/app_snackbar.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/enums.dart';
import 'package:al_sultan_ecommerce/features/nav_bar/controllers/seller_nav_bar_controller.dart';
import 'package:al_sultan_ecommerce/features/nav_bar/presentation/screens/seller_nav_bar.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/services/Auth_service.dart';
import '../../../core/services/network_caller.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/logging/logger.dart';
import '../presentation/screen/payment_otp_screen.dart';

class SubscriptionController extends GetxController {
  RxBool isLoading = false.obs;
  final numberController = TextEditingController();
  final birthController = TextEditingController();
  final otpController = TextEditingController();

  var selectedPlan = ''.obs;

  Future<void> payment(
    String amount,
    PaymentType type,
    SubscriptionItem time,
  ) async {
    final number = numberController.text.trim();
    final birth = birthController.text.trim();

    if (number.isEmpty) {
      AppSnackBar.showError(AppText.pleaseEnterMobileNumber.tr);
      return;
    }

    if (type == PaymentType.sadadapi) {
      if (birth.isEmpty) {
        AppSnackBar.showError(AppText.pleaseEnterBirth.tr);
        return;
      }
    }

    try {
      isLoading.value = true;
      final Map<String, dynamic> requestBody = {
        'mobileNumber': number,
        if (type == PaymentType.sadadapi) 'birthYear': birth,
        'vendor': type.name,
        'amount': amount,
        'subscriptionItem': time.name,
      };
      final response = await NetworkCaller().postRequest(
        AppUrls.payments,
        body: requestBody,
        token: "Bearer ${AuthService.token}",
      );

      if (response.isSuccess) {
        final responseData = response.responseData;
        int processId = responseData['data']['result']['process_id'] ?? "";

        AppSnackBar.showSuccess(AppText.otpSend.tr);
        Get.to(
          () => PaymentOtpScreen(
            processId: processId.toString(),
            type: type,
            amount: amount,
            time: time,
          ),
        );
        close();
      }
    } catch (e, stack) {
      AppLoggerHelper.error('Error: $e stack: $stack');
      AppSnackBar.showError(AppText.errorDuringPayment.tr);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> otpVerify(
    String processId,
    String amount,
    PaymentType type,
    SubscriptionItem time,
  ) async {
    final otp = otpController.text.trim();

    if (otp.isEmpty) {
      AppSnackBar.showError(AppText.pleaseEnterOTP.tr);
      return;
    }

    try {
      isLoading.value = true;
      final Map<String, dynamic> requestBody = {
        "processId": processId,
        "otpCode": otp,
        "invoiceNo": processId,
        'vendor': type.name,
        'amount': amount,
        'subscriptionItem': time.name,
      };
      final response = await NetworkCaller().postRequest(
        AppUrls.confirm,
        body: requestBody,
        token: "Bearer ${AuthService.token}",
      );

      if (response.isSuccess) {
        AppSnackBar.showSuccess(AppText.subsriptionSuccess.tr);
        Get.find<SellerNavBarController>().changeIndex(3);
        Get.offAll(() => SellerNavBar());
        otpController.clear();
      }
    } catch (e, stack) {
      AppLoggerHelper.error('Error: $e stack: $stack');
      AppSnackBar.showError(AppText.errorDuringPayment.tr);
    } finally {
      isLoading.value = false;
    }
  }

  void close() {
    numberController.clear();
    birthController.clear();
  }
}
