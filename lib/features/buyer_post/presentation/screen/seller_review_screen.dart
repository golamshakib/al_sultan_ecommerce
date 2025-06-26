import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:al_sultan_ecommerce/core/common/widgets/custom_app_bar.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import '../../controller/seller_review_controller.dart';
import '../widgets/seller_profile_details.dart';
import '../widgets/seller_review.dart';

// SellerReviewScreen Widget
class SellerReviewScreen extends StatelessWidget {
  final String userId;
  SellerReviewScreen({super.key, required this.userId});
  final controller = Get.put(SellerReviewController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppText.sellerReviewTitle.tr),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10.h),
                Center(child: SellerProfileDetails(userId: userId)),
                SizedBox(height: 24.h),
                SellerReview(userId: userId),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
