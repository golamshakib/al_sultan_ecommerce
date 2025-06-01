import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/home_profile_header.dart';
import '../widgets/recent_post_list.dart';

class SellerHomeScreen extends StatelessWidget {
  const SellerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 14.h),
            HomeProfileHeader(isLocation: true),
            SizedBox(height: 38.h),
            CustomText(text: AppText.recentPost.tr, fontSize: 18.sp),
            SizedBox(height: 14.h),
            Expanded(child: RecentPostList(isBuyer: false)),
          ],
        ),
      ),
    );
  }
}
