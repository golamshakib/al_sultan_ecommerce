import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/utils/constants/app_texts.dart';
import '../../controller/seller_review_controller.dart';

class SellerProfileDetails extends StatelessWidget {
  final String userId;
  SellerProfileDetails({super.key, required this.userId});
  final controller = Get.find<SellerReviewController>();

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchSellerData(userId);
    });
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(
              controller.sellerReviewModel.value?.data?.image ?? '',
            ),
          ),
          SizedBox(height: 12.h),
          Column(
            children: [
              CustomText(
                text: controller.sellerReviewModel.value?.data?.name ?? '',
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
              ),
              CustomText(
                text: AppText.sellerLabel.tr,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.light,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
