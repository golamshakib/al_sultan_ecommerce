import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../widgets/payment_list_box.dart';
import 'payment_information_screen.dart';

class PaymentListScreen extends StatelessWidget {
  final SubscriptionItem time;
  const PaymentListScreen({
    super.key,
    required this.amount,
    required this.time,
  });
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppText.paymentList.tr),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.h),
        child: Column(
          children: [
            PaymentListBox(
              title: AppText.sadad.tr,
              onTap: () {
                Get.to(
                  () => PaymentInformationScreen(
                    type: PaymentType.sadadapi,
                    amount: amount,
                    time: time,
                  ),
                );
              },
            ),
            SizedBox(height: 16.h),
            PaymentListBox(
              title: AppText.adfali.tr,
              onTap: () {
                Get.to(
                  () => PaymentInformationScreen(
                    type: PaymentType.edfali,
                    amount: amount,
                    time: time,
                  ),
                );
              },
            ),
            SizedBox(height: 16.h),
            PaymentListBox(title: AppText.localBankCards.tr, onTap: () {}),
            SizedBox(height: 16.h),
            PaymentListBox(title: AppText.mpgs.tr, onTap: () {}),
            SizedBox(height: 16.h),
            PaymentListBox(title: AppText.tLyncService.tr, onTap: () {}),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}
