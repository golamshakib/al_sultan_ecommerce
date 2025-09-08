import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/common/styles/custom_text_field.dart';
import 'package:al_sultan_ecommerce/core/common/widgets/custom_app_bar.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Required for inputFormatters
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_button.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/enums.dart';
import '../../controller/subscription_controller.dart';

class PaymentInformationScreen extends StatelessWidget {
  final PaymentType type;
  final String amount;
  final SubscriptionItem time;
  final controller = Get.put(SubscriptionController());
  PaymentInformationScreen({
    super.key,
    required this.type,
    required this.amount, required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppText.information.tr),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(text: AppText.mobileNumber.tr),
            SizedBox(height: 12.h),
            CustomTextField(
              controller: controller.numberController,
              hintText: AppText.enterMobileNumber.tr,
              keyboardType: TextInputType.phone,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
            SizedBox(height: 16.h),
            if (type == PaymentType.sadadapi) ...[
              CustomText(text: AppText.yearOfBirth.tr),
              SizedBox(height: 12.h),
              CustomTextField(
                controller: controller.birthController,
                hintText: AppText.enterYearOfBirth.tr,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
              ),
            ],
            SizedBox(height: 24.h),
            Obx(
              () => Center(
                child:
                    controller.isLoading.value
                        ? SpinKitWave(color: AppColors.primary, size: 30.0)
                        : CustomButton(
                          onPressed: () {
                            controller.payment(amount, type, time);
                          },
                          title: AppText.payment.tr,
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
