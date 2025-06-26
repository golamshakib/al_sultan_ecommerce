import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../language/controller/language_controller.dart';
import '../../controller/comment_controller.dart';

class ViewCommentScreen extends StatelessWidget {
  final String postId;
  ViewCommentScreen({super.key, required this.postId});
  final controller = Get.put(CommentController());

  @override
  Widget build(BuildContext context) {
    final isArabic =
        Get.find<LanguageController>(tag: null).language.value == 'ar';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchsSellerComment(postId);
    });

    return Scaffold(
      appBar: CustomAppBar(title: AppText.viewComment.tr),
      body: Padding(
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
                    child: CustomText(text: AppText.noCommentsFound.tr),
                  );
                } else {
                  final data = controller.commentModel.value!.data![0];
                  return Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12.h),
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xffDCDCDC)),
                      borderRadius: BorderRadius.circular(8.h),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(text: data.sellerName ?? ""),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            CustomText(text: "${AppText.distance.tr}: "),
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
                      ],
                    ),
                  );
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}
