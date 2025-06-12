import 'package:al_sultan_ecommerce/core/common/styles/custom_button.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../home/controller/comment_controller.dart';

class BuyerViewCommentSceen extends StatelessWidget {
  final String postId;
  BuyerViewCommentSceen({super.key, required this.postId});
  final controller = Get.put(CommentController());

  @override
  Widget build(BuildContext context) {
    controller.fetchsBuyerComment();
    return Scaffold(
      appBar: CustomAppBar(title: AppText.viewComment.tr),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.h),
        child: Column(
          children: [
            SizedBox(height: 36.h),
            Expanded(
              child: GetBuilder<CommentController>(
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
                      controller.commentModel.value!.data == null ||
                      controller.commentModel.value!.data!.isEmpty) {
                    return Center(child: CustomText(text: "No comments found"));
                  } else {
                    return ListView.builder(
                      itemCount: controller.commentModel.value!.data!.length,
                      itemBuilder: (context, index) {
                        final data =
                            controller.commentModel.value!.data![index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: 16.h),
                          child: Container(
                            padding: EdgeInsets.all(12.h),
                            decoration: BoxDecoration(
                              border: Border.all(color: Color(0xffDCDCDC)),
                              borderRadius: BorderRadius.circular(8.h),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(text: data.name ?? "Unknown User"),
                                SizedBox(height: 4.h),
                                Row(
                                  children: [
                                    CustomText(
                                      text: "${AppText.distance.tr}: ",
                                    ),
                                    CustomText(
                                      text: "${data.distance ?? 0}km",
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.light,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 4.h),
                                Row(
                                  children: [
                                    CustomText(text: "${AppText.brand.tr}: "),
                                    CustomText(
                                      text: "${data.brand ?? 'Unknown'} ",
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.light,
                                    ),
                                    if (data.sameBrand == true) ...[
                                      CustomText(
                                        text: "(${AppText.sameBrand.tr})",
                                        fontWeight: FontWeight.w400,
                                        fontSize: 16.sp,
                                        color: AppColors.light,
                                      ),
                                    ],
                                  ],
                                ),
                                SizedBox(height: 12.h),
                                CustomText(
                                  text: "${AppText.comment.tr}:",
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                ),
                                SizedBox(height: 4.h),
                                Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.all(12.h),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: AppColors.stock),
                                    borderRadius: BorderRadius.circular(8.h),
                                  ),
                                  child: CustomText(
                                    text: data.comment ?? "",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16.sp,
                                    color: AppColors.light,
                                  ),
                                ),
                                SizedBox(height: 16.h),
                                Padding(
                                  padding: EdgeInsets.only(right: 200.w),
                                  child: CustomButton(
                                    onPressed: () {},
                                    title: AppText.sendMessage.tr,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
