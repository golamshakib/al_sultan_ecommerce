import 'package:al_sultan_ecommerce/core/common/styles/custom_button.dart';
import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../../core/utils/constants/enums.dart';
import 'payment_list_screen.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppText.subcription.tr),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            SizedBox(height: 18.h),
            box(
              mainTitle: AppText.month.tr,
              subtitle1: '• ${AppText.monthly.tr} LD 7.99',
              subtitle2: '• ${AppText.access.tr}',
              onPressed: () {
                Get.to(
                  () => PaymentListScreen(
                    amount: '7.99',
                    time: SubscriptionItem.monthly,
                  ),
                );
              },
            ),
            SizedBox(height: 18.h),
            box(
              mainTitle: AppText.year.tr,
              subtitle1: '• ${AppText.yearly.tr} LD 59.99',
              subtitle2: '• ${AppText.access.tr}',
              onPressed: () {
                Get.to(
                  () => PaymentListScreen(
                    amount: '5.99',
                    time: SubscriptionItem.annual,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget box({
    required String mainTitle,
    required String subtitle1,
    required String subtitle2,
    required VoidCallback onPressed,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 13.h),
      decoration: BoxDecoration(
        color: Color(0xffF6F6F6),
        borderRadius: BorderRadius.circular(8.h),
        border: Border.all(color: Color(0xffC5C5C5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: CustomText(text: mainTitle, fontSize: 18.sp)),
          SizedBox(height: 20.h),
          CustomText(
            text: subtitle1,
            fontSize: 14.sp,
            color: AppColors.light,
            fontWeight: FontWeight.w400,
          ),
          SizedBox(height: 18.h),
          CustomText(
            text: subtitle2,
            fontSize: 14.sp,
            color: AppColors.light,
            fontWeight: FontWeight.w400,
          ),
          SizedBox(height: 18.h),
          CustomButton(onPressed: onPressed, title: AppText.subscribe.tr),
        ],
      ),
    );
  }
}
