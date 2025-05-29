import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_button.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../controller/language_controller.dart';

class LanguageScreen extends StatelessWidget {
  LanguageScreen({super.key});
  final LanguageController controller = Get.put(LanguageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              SizedBox(height: 84.h),
              _buildLanguageSection(),
              Spacer(),
              CustomButton(
                onPressed: () {
                  controller.saveLanguage(controller.selectedLanguage.value);
                  Get.toNamed(AppRoute.onboardingScreen);
                  // Get.back();
                  // AppSnackBar.showSuccess(AppText.languageSuccessful.tr);
                },
                title: AppText.next.tr,
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          isOutfit: true,
          fontWeight: FontWeight.w600,
          text: AppText.languageTitle.tr,
          fontSize: 24.sp,
          color: AppColors.textPrimary,
        ),
        SizedBox(height: 54.h),
        _buildLanguageTile(AppText.english.tr, 'en'),
        SizedBox(height: 16.h),
        _buildLanguageTile(AppText.arabic.tr, 'ar'),
      ],
    );
  }

  Widget _buildLanguageTile(String language, String value) {
    return Obx(
      () => GestureDetector(
        onTap: () {
          controller.selectedLanguage.value = value;
        },
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.h),
          decoration: BoxDecoration(
            color:
                controller.selectedLanguage.value == value
                    ? AppColors.primary
                    : AppColors.white,
            borderRadius: BorderRadius.circular(8.h),
            border: Border.all(
              color:
                  controller.selectedLanguage.value == value
                      ? AppColors.primary
                      : const Color(0xffE3E3E9),
            ),
          ),
          child: CustomText(
            isOutfit: true,
            text: language,
            color:
                controller.selectedLanguage.value == value
                    ? AppColors.white
                    : AppColors.textPrimary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
