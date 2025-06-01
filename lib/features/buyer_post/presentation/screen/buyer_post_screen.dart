import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../home/presentation/widgets/recent_post_list.dart';

class BuyerPostScreen extends StatelessWidget {
  const BuyerPostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              Center(
                child: CustomText(
                  text: AppText.posts.tr,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 35.h),
              Expanded(child: RecentPostList(isBuyer: true)),
            ],
          ),
        ),
      ),
    );
  }
}
