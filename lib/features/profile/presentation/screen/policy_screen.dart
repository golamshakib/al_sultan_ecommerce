import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';

class PolicyScreen extends StatelessWidget {
  const PolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppText.policy.tr),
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
          text: AppText.privacyPolicy.tr,
          fontWeight: FontWeight.w600,
          fontSize: 18.sp,
          color: AppColors.primary,
        ),
        SizedBox(height: 12.h),
        _buildSubSection(
          AppText.introductionTitle.tr,
          AppText.introductionDescription.tr,
        ),
        _buildSubSection(
          AppText.informationCollectionTitle.tr,
          AppText.informationCollectionDescription.tr,
        ),
        _buildSubSection(
          AppText.informationUseTitle.tr,
          AppText.informationUseDescription.tr,
        ),
        _buildSubSection(
          AppText.informationSharingTitle.tr,
          AppText.informationSharingDescription.tr,
        ),
        _buildSubSection(
          AppText.dataStorageTitle.tr,
          AppText.dataStorageDescription.tr,
        ),
        _buildSubSection(
          AppText.userResponsibilitiesTitle.tr,
          AppText.userResponsibilitiesDescription.tr,
        ),
        _buildSubSection(
          AppText.noFinancialDataTitle.tr,
          AppText.noFinancialDataDescription.tr,
        ),
        _buildSubSection(
          AppText.userRightsTitle.tr,
          AppText.userRightsDescription.tr,
        ),
        _buildSubSection(
          AppText.accountSuspensionPrivacyTitle.tr,
          AppText.accountSuspensionPrivacyDescription.tr,
        ),
        _buildSubSection(
          AppText.noLiabilityTitle.tr,
          AppText.noLiabilityDescription.tr,
        ),
        _buildSubSection(
          AppText.policyChangesTitle.tr,
          AppText.policyChangesDescription.tr,
        ),
        _buildSubSection(
          AppText.contactUsTitle.tr,
          AppText.contactUsDescription.tr,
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
