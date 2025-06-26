import 'package:al_sultan_ecommerce/core/common/styles/custom_button.dart';
import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/common/styles/custom_text_field.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/utils/constants/app_texts.dart';
import '../../controller/seller_review_controller.dart';

class SellerReview extends StatelessWidget {
  final String userId;
  SellerReview({super.key, required this.userId});
  final controller = Get.find<SellerReviewController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomText(
          textAlign: TextAlign.center,
          text: AppText.sellerExperienceQuestion.tr,
          fontSize: 24.sp,
          fontWeight: FontWeight.w500,
        ),
        SizedBox(height: 24.h),
        Container(
          padding: EdgeInsets.all(25.h),
          decoration: BoxDecoration(
            border: Border.symmetric(
              horizontal: BorderSide(color: AppColors.stock),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomText(
                text: AppText.overallRating.tr,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.light,
              ),
              SizedBox(height: 16.h),
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                    (index) => GestureDetector(
                      onTap: () {
                        controller.selectedStar.value = index + 1;
                      },
                      child: Icon(
                        Icons.star,
                        color:
                            index < controller.selectedStar.value
                                ? AppColors.primary
                                : AppColors.light,
                        size: 60,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        Align(
          alignment: Alignment.topLeft,
          child: CustomText(
            textAlign: TextAlign.start,
            text: AppText.addDetailedReview.tr,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        CustomTextField(
          maxLine: 5,
          controller: controller.reviewController,
          hintText: AppText.enterReviewHint.tr,
        ),
        SizedBox(height: 16.h),
        Row(
          children: [
            Expanded(
              child: CustomButton(
                buttonColor: AppColors.white,
                buttonTextColor: AppColors.primary,
                onPressed: () {
                  Get.back();
                },
                title: AppText.cancelButton.tr,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: CustomButton(
                onPressed: () {
                  controller.review(userId);
                },
                title: AppText.submitButton.tr,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
