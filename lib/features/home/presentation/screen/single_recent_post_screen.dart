import 'package:al_sultan_ecommerce/core/common/styles/custom_button.dart';
import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/image_path.dart';
import 'package:al_sultan_ecommerce/features/home/controller/recent_post_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../buyer_post/presentation/screen/buyer_view_comment_sceen.dart';
// import '../../../buyer_post/presentation/screen/close_post_screen.dart';
import '../../../language/controller/language_controller.dart';
import 'create_comment_screen.dart';
import 'view_comment_screen.dart';

class SingleRecentPostScreen extends StatelessWidget {
  final bool isBuyer;
  final String id;
  SingleRecentPostScreen({super.key, required this.id, required this.isBuyer});
  final controller = Get.put(RecentPostController());

  @override
  Widget build(BuildContext context) {
    final isArabic =
        Get.find<LanguageController>(tag: null).language.value == 'ar';

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchSingleRecentPostData(id);
    });

    return Scaffold(
      appBar: CustomAppBar(title: AppText.postDetail.tr),
      body: Obx(() {
        if (controller.isLoading.value) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(16.0),
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 200.0,
                    width: double.infinity,
                    color: Colors.white,
                  ),
                  SizedBox(height: 16.0),
                  Container(height: 20.0, width: 150.0, color: Colors.white),
                  SizedBox(height: 8.0),
                  Container(height: 16.0, width: 200.0, color: Colors.white),
                  SizedBox(height: 8.0),
                  Container(height: 16.0, width: 100.0, color: Colors.white),
                  SizedBox(height: 8.0),
                  Container(height: 16.0, width: 120.0, color: Colors.white),
                  SizedBox(height: 8.0),
                  Container(height: 16.0, width: 250.0, color: Colors.white),
                  SizedBox(height: 16.0),
                  Container(
                    padding: EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Column(
                      children: [
                        Container(
                          height: 14.0,
                          width: double.infinity,
                          color: Colors.white,
                        ),
                        SizedBox(height: 8.0),
                        Container(
                          height: 14.0,
                          width: double.infinity,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.0),
                  Container(
                    height: 40.0,
                    width: double.infinity,
                    color: Colors.white,
                  ),
                  SizedBox(height: 8.0),
                  Container(
                    height: 40.0,
                    width: double.infinity,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          );
        }

        // Handle null or empty data
        if (controller.singleRecentPostModel.value == null ||
            controller.singleRecentPostModel.value!.data == null) {
          return Center(
            child: CustomText(
              text: AppText.noCommentsFound.tr,
              fontSize: 18.sp,
            ),
          );
        }

        // Get the post data
        final postData = controller.singleRecentPostModel.value!.data!;

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.h),
          child: Directionality(
            textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 24.h),
                // Dynamic Image Display
                if (postData.images != null && postData.images!.isNotEmpty)
                  SizedBox(
                    height: 120.h,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        postData.images!.length,
                        (index) => Expanded(
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 12.w),
                            child: Image.network(
                              postData.images![index],
                              fit: BoxFit.fill,
                              width: double.infinity,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  ImagePath.placeholder,
                                  fit: BoxFit.fill,
                                  width: double.infinity,
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                // Buyer Name (Using buyerId or fetch buyer name if needed)
                if (isBuyer == false) ...[
                  SizedBox(height: 18.h),
                  Row(
                    children: [
                      CustomText(
                        text: "${AppText.buyerName.tr}: ",
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                      CustomText(
                        text: postData.buyer?.name ?? 'N/A',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.light,
                      ),
                    ],
                  ),
                ],
                SizedBox(height: 12.h),
                // Product Name
                Row(
                  children: [
                    CustomText(
                      text: "${AppText.productName.tr}: ",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    CustomText(
                      text: postData.name ?? 'N/A',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.light,
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                // Brand
                Row(
                  children: [
                    CustomText(
                      text: "${AppText.brand.tr}: ",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    CustomText(
                      text: postData.brandName ?? 'N/A',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.light,
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                // Category
                Row(
                  children: [
                    CustomText(
                      text: "${AppText.category.tr}: ",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    CustomText(
                      text: postData.category ?? 'N/A',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.light,
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                // Address
                Row(
                  children: [
                    CustomText(
                      text: "${AppText.address.tr}: ",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    Expanded(
                      child: CustomText(
                        text: postData.address ?? 'N/A',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.light,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                // Description
                CustomText(
                  text: "${AppText.description.tr}: ",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: 12.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 22.5.w,
                    vertical: 12.h,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffDCDCDC)),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: CustomText(
                    text: postData.description ?? 'N/A',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.light,
                  ),
                ),
                SizedBox(height: 8.h),
                if (isBuyer == true) ...[
                  CustomText(
                    text:
                        "${postData.numberOfOffers ?? 0} ${AppText.comments.tr}",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ],
                SizedBox(height: 49.h),

                /// Buyer View Comment Button
                if (isBuyer == true) ...[
                  CustomButton(
                    onPressed: () {
                      Get.to(
                        () => BuyerViewCommentSceen(postId: postData.id ?? ''),
                      );
                    },
                    title: AppText.viewComment.tr,
                  ),
                  SizedBox(height: 22.h),
                  Obx(
                    () =>
                        controller.isLoading.value
                            ? SpinKitWave(color: AppColors.primary, size: 30.0)
                            : CustomButton(
                              onPressed: () {
                                // Get.to(() => ClosePostScreen(postId: postData.id ?? ''));
                                controller.closePost(postData.id ?? '');
                              },
                              title: AppText.closePost.tr,
                              buttonColor: AppColors.white,
                              buttonTextColor: AppColors.primary,
                            ),
                  ),
                ],

                /// Comment Button
                if (isBuyer == false) ...[
                  if (postData.isComment == false)
                    CustomButton(
                      onPressed: () {
                        Get.to(
                          () => CreateCommentScreen(postId: postData.id ?? ''),
                        );
                      },
                      title: AppText.comment.tr,
                    ),
                  // View Comment Button
                  if (postData.isComment == true) ...[
                    CustomButton(
                      onPressed: () {
                        Get.to(
                          () => ViewCommentScreen(postId: postData.id ?? ''),
                        );
                      },
                      title: AppText.viewComment.tr,
                      buttonColor: AppColors.white,
                      buttonTextColor: AppColors.primary,
                    ),
                  ],
                ],
              ],
            ),
          ),
        );
      }),
    );
  }
}
