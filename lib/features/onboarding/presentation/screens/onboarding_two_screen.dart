import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_button.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../../core/utils/constants/enums.dart';
import '../../../../core/utils/constants/image_path.dart';
import '../../../../routes/app_routes.dart';

class OnboardingTwoScreen extends StatelessWidget {
  OnboardingTwoScreen({super.key});
  final Role arguments = Get.arguments as Role;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset(
            ImagePath.onboarding1,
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
                  text: AppText.onborading2Title.tr,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: 12.h),
                CustomText(
                  textAlign: TextAlign.center,
                  text: AppText.onborading2Subtitle.tr,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 40.h),
                CustomButton(
                  onPressed: () {
                    Get.toNamed(AppRoute.loginScreen, arguments: Role.BUYER);
                  },
                  title: AppText.login.tr,
                ),
                SizedBox(height: 20.h),
                CustomButton(
                  onPressed: () {
                    Get.toNamed(AppRoute.signUpScreen, arguments: Role.SELLER);
                  },
                  title: AppText.register.tr,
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
