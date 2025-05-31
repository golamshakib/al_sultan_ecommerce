import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart'; // Import shimmer package
import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../controller/comment_controller.dart';

class ViewCommentScreen extends StatelessWidget {
  final String postId;
  ViewCommentScreen({super.key, required this.postId});
  final controller = Get.put(CommentController());

  @override
  Widget build(BuildContext context) {
    // Fetch the comment data when the screen loads
    controller.fetchSingleRecentPostData();

    return Scaffold(
      appBar: CustomAppBar(title: AppText.viewComment.tr),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.h),
        child: Column(
          children: [
            SizedBox(height: 36.h),
            // Use GetBuilder to reactively update the UI based on controller data
            GetBuilder<CommentController>(
              builder: (controller) {
                if (controller.isLoading.value) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 150.w,
                          height: 16.h,
                          color: Colors.white,
                        ),
                        SizedBox(height: 4.h),
                        Container(
                          width: 100.w,
                          height: 14.h,
                          color: Colors.white,
                        ),
                        SizedBox(height: 4.h),
                        Container(
                          width: 80.w,
                          height: 14.h,
                          color: Colors.white,
                        ),
                        SizedBox(height: 8.h),
                        Container(
                          width: double.infinity,
                          height: 16.h,
                          color: Colors.white,
                        ),
                        SizedBox(height: 4.h),
                        Container(
                          width: 200.w,
                          height: 16.h,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  );
                } else if (controller.commentModel.value == null ||
                    controller.commentModel.value!.data == null) {
                  return Center(child: CustomText(text: "No comments found"));
                } else {
                  final data = controller.commentModel.value!.data!;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: data.name ?? "Unknown User",
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                      ),
                      SizedBox(height: 4.h),
                      CustomText(
                        text: "${AppText.distance.tr}: ${data.distance}km",
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                        color: AppColors.secondary,
                      ),
                      SizedBox(height: 4.h),
                      CustomText(
                        text: "${AppText.brand.tr}: ${data.brand}",
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                        color: AppColors.secondary,
                      ),
                      SizedBox(height: 12.h),
                      CustomText(
                        text: "${AppText.comment.tr}:",
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                      ),
                      SizedBox(height: 4.h),
                      CustomText(
                        text: data.comment ?? "",
                        fontWeight: FontWeight.w400,
                        fontSize: 16.sp,
                        color: AppColors.secondary,
                      ),
                    ],
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
