import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/features/notification/presentation/screens/notification_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:al_sultan_ecommerce/features/profile/controller/profile_controller.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/common/styles/custom_text.dart';

class HomeProfileHeader extends StatelessWidget {
  final bool isLocation;
  HomeProfileHeader({super.key, required this.isLocation});
  final profileController = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      profileController.fetchProfileData();
    });
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Obx(() {
          if (profileController.isLoading.value &&
              profileController.profileModel.value == null) {
            return Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(width: 120.w, height: 18.h, color: Colors.white),
                  SizedBox(height: 8.h),
                  Container(width: 80.w, height: 14.h, color: Colors.white),
                ],
              ),
            );
          }
          final profile = profileController.profileModel.value;
          if (profile == null || profile.data == null) {
            return Center(child: CustomText(text: AppText.noProfileAvailbe.tr));
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: profile.data?.name ?? '',
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
              if (isLocation == true)
                CustomText(
                  text: profile.data?.location ?? '',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.light,
                ),
            ],
          );
        }),
        GestureDetector(
          onTap: () {
            Get.to(() => NotificationScreen());
          },
          child: Container(
            padding: EdgeInsets.all(6.h),
            decoration: BoxDecoration(
              color: AppColors.light,
              borderRadius: BorderRadius.circular(36.h),
            ),
            child: Icon(
              Icons.notifications,
              size: 24.sp,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
