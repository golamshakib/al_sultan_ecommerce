import 'package:al_sultan_ecommerce/core/common/styles/custom_button.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../../core/utils/constants/image_path.dart';
import '../../../chat/presentation/screen/chat_inbox_screens.dart';
import '../../../home/controller/comment_controller.dart';
import '../../../language/controller/language_controller.dart';

class BuyerViewCommentSceen extends StatelessWidget {
  final String postId;
  BuyerViewCommentSceen({super.key, required this.postId});
  final controller = Get.put(CommentController());

  @override
  Widget build(BuildContext context) {
    final isArabic =
        Get.find<LanguageController>(tag: null).language.value == 'ar';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchsBuyerComment(postId);
    });
    return Scaffold(
      appBar: CustomAppBar(title: AppText.viewComment.tr),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.h),
          child: Directionality(
            textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: Column(
              children: [
                SizedBox(height: 36.h),
                Obx(() {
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
                    return Center(
                      child: CustomText(
                        text: AppText.noCommentsFound.tr,
                        fontSize: 18.sp,
                      ),
                    );
                  } else {
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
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
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                      text:
                                          data.sellerName ??
                                          AppText.unknownUser.tr,
                                    ),
                                    Row(
                                      children: List.generate(5, (index) {
                                        double rating =
                                            (data.sellerAvgRating ?? 0.0)
                                                .toDouble();
                                        if (index < rating.floor()) {
                                          return Icon(
                                            Icons.star,
                                            color: AppColors.primary,
                                            size: 20.sp,
                                          );
                                        } else if (index < rating &&
                                            rating % 1 != 0) {
                                          return Icon(
                                            Icons.star_half,
                                            color: AppColors.primary,
                                            size: 20.sp,
                                          );
                                        } else {
                                          return Icon(
                                            Icons.star_border,
                                            color: AppColors.primary,
                                            size: 20.sp,
                                          );
                                        }
                                      }),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 4.h),
                                Row(
                                  children: [
                                    CustomText(
                                      text: "${AppText.distance.tr}: ",
                                    ),
                                    CustomText(
                                      text: "${data.distanceKm ?? 0} km",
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
                                      text: "${data.brandName ?? ''} ",
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.light,
                                    ),
                                    if (data.isSameBrand == true) ...[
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
                                    text: data.offerDetail ?? "",
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16.sp,
                                    color: AppColors.light,
                                  ),
                                ),
                                SizedBox(height: 16.h),
                                Padding(
                                  padding: EdgeInsets.only(right: 200.w),
                                  child: CustomButton(
                                    onPressed: () {
                                      Get.to(
                                        () => ChatInboxScreen(
                                          isBuyer: true,
                                          user2ndId: data.sellerId ?? '',
                                          userName: data.sellerName ?? '',
                                          profileImage:
                                              data.sellerImage?.isNotEmpty ==
                                                      true
                                                  ? data.sellerImage!
                                                  : ImagePath.round,
                                        ),
                                      );
                                    },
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
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
