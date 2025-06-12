import 'package:al_sultan_ecommerce/core/common/styles/custom_text_field.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart'
    show AppColors;
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/image_path.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart'; // Import shimmer package

import '../../../../core/common/styles/custom_text.dart';
import '../../controller/profile_controller.dart';

class ProfileHeader extends StatelessWidget {
  ProfileHeader({super.key});

  final controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final profileData = controller.profileModel.value?.data;
      final name = profileData?.name ?? "";

      if (controller.nameController.text.isEmpty) {
        controller.nameController.text = name;
      }

      return Column(
        children: [
          Center(
            child: Stack(
              children: [
                controller.isLoading.value
                    ? Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        width: 100.w,
                        height: 100.h,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                    )
                    : SizedBox(
                      width: 100.w,
                      height: 100.h,
                      child: ClipOval(
                        child:
                            controller.selectedImage.value != null
                                ? Image.file(
                                  controller.selectedImage.value!,
                                  fit: BoxFit.cover,
                                )
                                : Image.network(
                                  profileData?.image ?? ImagePath.round,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Image.asset(
                                      ImagePath.round,
                                      fit: BoxFit.cover,
                                    );
                                  },
                                ),
                      ),
                    ),

                if (!controller.isLoading.value)
                  Positioned(
                    bottom: 0.h,
                    right: 0.w,
                    child: GestureDetector(
                      onTap: () {
                        controller.pickImage();
                      },
                      child: Container(
                        padding: EdgeInsets.all(6.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                          border: Border.all(
                            color: const Color(0xffF9F9F9),
                            width: 1.5.w,
                          ),
                        ),
                        child: Icon(
                          Icons.edit,
                          size: 12.sp,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Center(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Shimmer effect for name while loading
                controller.isLoading.value
                    ? Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        width: 200.w,
                        height: 20.h,
                        color: Colors.white,
                      ),
                    )
                    : controller.isEditingName.value
                    ? SizedBox(
                      width: 200.w,
                      child: CustomTextField(
                        controller: controller.nameController,
                        hintText: "${AppText.enter.tr} ${AppText.name.tr}",
                        onChange: (value) {
                          controller.updateName(value);
                          controller.isEditingName.value = false;
                        },
                      ),
                    )
                    : CustomText(
                      text:
                          controller.nameController.text.isEmpty
                              ? "No Name"
                              : controller.nameController.text,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                SizedBox(width: 8.w),
                // Edit icon for name (hidden during loading)
                if (!controller.isLoading.value)
                  GestureDetector(
                    onTap: () {
                      controller.isEditingName.value =
                          !controller.isEditingName.value;
                      if (controller.isEditingName.value) {
                        controller.nameController.text =
                            controller.nameController.text;
                      }
                    },
                    child: Icon(
                      controller.isEditingName.value ? Icons.check : Icons.edit,
                      color: AppColors.primary,
                      size: 20.sp,
                    ),
                  ),
              ],
            ),
          ),
        ],
      );
    });
  }
}
