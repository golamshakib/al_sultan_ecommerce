import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/features/home/controller/recent_post_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../screen/single_recent_post_screen.dart';
import 'recent_post_box.dart';

class RecentPostList extends StatelessWidget {
  final bool isBuyer;
  RecentPostList({super.key, required this.isBuyer});
  final recentPostController = Get.put(RecentPostController());

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      recentPostController.fetchRecentPostData(isBuyer);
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
                  borderRadius: BorderRadius.circular(8.h),
                  color: Colors.white,
                  boxShadow: [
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
      if (recentPostController.recentPostModel.value == null ||
          recentPostController.recentPostModel.value!.data == null ||
          recentPostController.recentPostModel.value!.data!.isEmpty) {
        return Center(child: CustomText(text: "No recent posts available"));
      }
      return ListView.separated(
        itemCount: recentPostController.recentPostModel.value!.data!.length,
        separatorBuilder: (context, index) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          final post = recentPostController.recentPostModel.value!.data![index];
          return GestureDetector(
            onTap: () {
              Get.to(
                () =>
                    SingleRecentPostScreen(id: post.id ?? '', isBuyer: isBuyer),
              );
            },
            child: RecentPostBox(
              name: post.name ?? "",
              image: post.images?.isNotEmpty == true ? post.images![0] : "",
              brand: post.brandName ?? "",
              location: post.address ?? "",
            ),
          );
        },
      );
    });
  }
}
