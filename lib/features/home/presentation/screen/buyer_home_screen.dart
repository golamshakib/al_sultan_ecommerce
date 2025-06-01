import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../widgets/categories.dart';
import '../widgets/home_profile_header.dart';

class BuyerHomeScreen extends StatelessWidget {
  const BuyerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 14.h),
              HomeProfileHeader(isLocation: false),
              SizedBox(height: 38.h),
              CustomText(text: AppText.categories.tr, fontSize: 18.sp),
              SizedBox(height: 16.h),
              Categories(),
              SizedBox(height: 16.h),
              CustomText(text: AppText.userGuideline.tr, fontSize: 18.sp),
              SizedBox(height: 16.h),
              CustomText(
                text: AppText.homeScreenTitle.tr,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.secondary,
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
