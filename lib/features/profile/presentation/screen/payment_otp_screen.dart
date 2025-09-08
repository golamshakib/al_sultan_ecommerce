import 'dart:developer';

import 'package:al_sultan_ecommerce/core/common/widgets/custom_app_bar.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_button.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/common/styles/custom_text_field.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/enums.dart';
import '../../controller/subscription_controller.dart';

class PaymentOtpScreen extends StatelessWidget {
  final String processId;
  final PaymentType type;
  final String amount;
  final SubscriptionItem time;

  PaymentOtpScreen({
    super.key,
    required this.processId,
    required this.type,
    required this.amount,
    required this.time,
  });

  final controller = Get.put(SubscriptionController());

  @override
  Widget build(BuildContext context) {
    log(processId);
    return Scaffold(
      appBar: CustomAppBar(title: AppText.otpVerify.tr),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(text: AppText.otp.tr),
            SizedBox(height: 12.h),
            CustomTextField(
              controller: controller.otpController,
              hintText: AppText.enterOTP.tr,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
            SizedBox(height: 24.h),
            Obx(
              () => Center(
                child:
                    controller.isLoading.value
                        ? SpinKitWave(color: AppColors.primary, size: 30.0)
                        : CustomButton(
                          onPressed: () {
                            controller.otpVerify(processId, amount, type, time);
                          },
                          title: AppText.otpVerification.tr,
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
