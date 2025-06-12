import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/app_snackbar.dart';
import '../../../../core/common/styles/custom_button.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../language/controller/language_controller.dart';

class ProfileLanguageScreen extends StatelessWidget {
  final controller = Get.put(LanguageController());

  ProfileLanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppText.language.tr),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            _buildLanguageSection(),
            const Spacer(),
            CustomButton(
              onPressed: () {
                controller.saveLanguage(controller.selectedLanguage.value);
                Get.back();
                AppSnackBar.showSuccess(AppText.languageSuccessful.tr);
              },
              title: AppText.saveChanges.tr,
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24.h),
        _buildLanguageTile(AppText.english.tr, 'en'),
        SizedBox(height: 8.h),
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
                    : Color(0xFFFAFAFA),
            borderRadius: BorderRadius.circular(8.h),
            border: Border.all(
              color:
                  controller.selectedLanguage.value == value
                      ? AppColors.primary
                      : const Color(0xffE3E3E9),
            ),
          ),
          child: CustomText(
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
