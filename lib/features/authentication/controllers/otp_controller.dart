import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {
  final otpController = TextEditingController();

  final RxBool isResendEnabled = false.obs;
  final RxString accessToken = ''.obs;
  final RxBool isLoading = false.obs;
  final RxInt start = 30.obs;
  final isProcessing = false.obs;
  Timer? timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
    Future.delayed(Duration.zero, resetState);
  }

  void resetState() {
    otpController.clear();
    startTimer();
  }

  void startTimer() {
    isResendEnabled(false);
    start.value = 30;
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (start.value <= 0) {
        isResendEnabled(true);
        timer.cancel();
      } else {
        start.value--;
      }
    });
  }
}
