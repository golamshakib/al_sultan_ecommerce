import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../controller/seller_details_controller.dart';
import '../screen/seller_review_screen.dart';
import 'seller_information_box.dart';

class SellerInformationList extends StatelessWidget {
  final bool isBuyer;
  final String postId;
  SellerInformationList({
    super.key,
    required this.isBuyer,
    required this.postId,
  });
  final recentPostController = Get.put(SellerDetailsController());

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      recentPostController.fetchSellerData(postId);
    });
    return Obx(() {
      if (recentPostController.isLoading.value) {
        return ListView.separated(
          itemCount: 5,
          separatorBuilder: (context, index) => SizedBox(height: 10.h),
          itemBuilder: (context, index) {
            return Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 15.w,
                  vertical: 10.5.h,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(0, 0, 0, 0.16),
                      offset: Offset(0, 1),
                      blurRadius: 4,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 75.w,
                      height: 84.h,
                      color: Colors.grey[300],
                    ),
                    SizedBox(width: 15.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 150.w,
                          height: 12.h,
                          color: Colors.grey[300],
                        ),
                        SizedBox(height: 12.h),
                        Container(
                          width: 100.w,
                          height: 12.h,
                          color: Colors.grey[300],
                        ),
                        SizedBox(height: 12.h),
                        Container(
                          width: 120.w,
                          height: 12.h,
                          color: Colors.grey[300],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }
      if (recentPostController.sellerDetailsModel.value == null ||
          recentPostController.sellerDetailsModel.value!.data == null ||
          recentPostController.sellerDetailsModel.value!.data!.isEmpty) {
        return Center(
          child: CustomText(text: AppText.noSellerList.tr, fontSize: 18.sp),
        );
      }
      return ListView.separated(
        itemCount: recentPostController.sellerDetailsModel.value!.data!.length,
        separatorBuilder: (context, index) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          final post =
              recentPostController.sellerDetailsModel.value!.data![index];
          return GestureDetector(
            onTap: () {
              Get.to(() => SellerReviewScreen(userId: post.sellerId ?? ''));
            },
            child: SellerInformationBox(
              seller: post.sellerName ?? "",
              image: post.sellerImage ?? "",
              shopName: post.shopName ?? "",
              location: post.address ?? "",
            ),
          );
        },
      );
    });
  }
}
