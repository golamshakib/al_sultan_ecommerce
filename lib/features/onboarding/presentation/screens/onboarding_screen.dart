import 'package:al_sultan_ecommerce/core/common/styles/custom_button.dart';
import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/enums.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/image_path.dart';
import 'package:al_sultan_ecommerce/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset(
            ImagePath.onboarding,
            fit: BoxFit.fill,
            width: 400.w,
            height: 450.h,
          ),
          Spacer(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                CustomText(
                  text: AppText.onboradingTitle.tr,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: 12.h),
                CustomText(
                  textAlign: TextAlign.center,
                  text: AppText.onboradingSubtitle.tr,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 40.h),
                CustomButton(
                  onPressed: () {
                    Get.toNamed(
                      AppRoute.onboardingTwoScreen,
                      arguments: Role.BUYER,
                    );
                  },
                  title: AppText.buyer.tr,
                ),
                SizedBox(height: 20.h),
                CustomButton(
                  onPressed: () {
                    Get.toNamed(
                      AppRoute.onboardingTwoScreen,
                      arguments: Role.SELLER,
                    );
                  },
                  title: AppText.seller.tr,
                  buttonColor: AppColors.textWhite,
                  buttonTextColor: AppColors.textSecondary,
                ),
                SizedBox(height: 60.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
