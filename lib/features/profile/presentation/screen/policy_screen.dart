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
      appBar: CustomAppBar(title: AppText.help.tr),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Container(
          padding: EdgeInsets.all(12.h),
          decoration: BoxDecoration(
            color: Color(0xffE8E8E8).withAlpha(127),
            borderRadius: BorderRadius.circular(8.h),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomText(
                text: "Help",
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
              SizedBox(height: 16.h),
              _buildSection(
                "Need guidance? Browse our helpful resources to find detailed explanations and troubleshooting tips. Whether you’re a seller or customer, we’ve made sure you have everything you need to enjoy seamless service",
              ),
              CustomText(
                text: "Support",
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
              SizedBox(height: 16.h),
              _buildSection(
                "Experiencing difficulties? Don’t worry—our support team is just a message away. Get in touch for www.alSultan.com with account issues, booking problems, or anything else you need help with. We’re here to make things right!",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: title,
          fontWeight: FontWeight.w500,
          fontSize: 14.sp,
          color: AppColors.secondary,
        ),
        SizedBox(height: 8.h),
        // ...paragraphs.map(
        //   (paragraph) => Padding(
        //     padding: EdgeInsets.only(bottom: 8.h),
        //     child: CustomText(
        //       text: paragraph,
        //       fontWeight: FontWeight.w400,
        //       fontSize: 14.sp,
        //       color: AppColors.secondary,
        //     ),
        //   ),
        // ),
        SizedBox(height: 16.h),
      ],
    );
  }
}
