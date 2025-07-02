import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppText.help.tr),
      body: Directionality(
        textDirection: TextDirection.ltr,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Container(
            padding: EdgeInsets.all(12.h),
            decoration: BoxDecoration(
              color: Color(0xffE8E8E8).withAlpha(127),
              borderRadius: BorderRadius.circular(8.h),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [_buildSection()],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: AppText.termsAndConditionsTitle.tr,
          fontWeight: FontWeight.w600,
          fontSize: 18.sp,
          color: AppColors.primary,
        ),
        SizedBox(height: 12.h),
        _buildSubSection(
          AppText.intermediaryRoleOnlyTitle.tr,
          AppText.termsAndConditionsDescription.tr,
        ),
        _buildSubSection(
          AppText.financialTransactionsTitle.tr,
          AppText.financialTransactionsDescription.tr,
        ),
        _buildSubSection(
          AppText.medicalProductsTitle.tr,
          AppText.medicalProductsDescription.tr,
        ),
        _buildSubSection(
          AppText.productQualityTitle.tr,
          AppText.productQualityDescription.tr,
        ),
        _buildSubSection(
          AppText.registrationTitle.tr,
          AppText.registrationDescription.tr,
        ),
        _buildSubSection(
          AppText.notificationsTitle.tr,
          AppText.notificationsDescription.tr,
        ),
        _buildSubSection(
          AppText.userCommunicationTitle.tr,
          AppText.userCommunicationDescription.tr,
        ),
        _buildSubSection(
          AppText.accountSuspensionTitle.tr,
          AppText.accountSuspensionDescription.tr,
        ),
        _buildSubSection(
          AppText.legalDisclaimerTitle.tr,
          AppText.legalDisclaimerDescription.tr,
        ),
        SizedBox(height: 16.h),
      ],
    );
  }

  Widget _buildSubSection(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: title,
          fontWeight: FontWeight.w600,
          fontSize: 18.sp,
          color: AppColors.primary,
        ),
        SizedBox(height: 12.h),
        CustomText(
          text: subtitle.replaceAll('\n', '\n\n'),
          fontWeight: FontWeight.w400,
          fontSize: 16.sp,
          color: AppColors.primary,
        ),
        SizedBox(height: 16.h),
      ],
    );
  }
}
