import 'package:al_sultan_ecommerce/core/common/styles/custom_text_field.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart'
    show AppColors;
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/image_path.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_text.dart';
import '../../controller/profile_controller.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String image;

  ProfileHeader({super.key, required this.name, required this.image});

  final controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    // Initialize the nameController with the initial name
    controller.nameController.text = name;

    return Column(
      children: [
        Center(
          child: Stack(
            children: [
              Obx(() {
                return SizedBox(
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
                              image,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  ImagePath.profile,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                  ),
                );
              }),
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
                      color: AppColors.theme,
                      border: Border.all(
                        color: const Color(0xffF9F9F9),
                        width: 1.5.w,
                      ),
                    ),
                    child: Icon(Icons.edit, size: 12.sp, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        Obx(() {
          return Center(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Toggle between TextField and CustomText based on isEditingName
                controller.isEditingName.value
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
                      text: controller.nameController.text,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                SizedBox(width: 8.w),
                GestureDetector(
                  onTap: () {
                    // Toggle editing mode
                    controller.isEditingName.value =
                        !controller.isEditingName.value;
                    if (controller.isEditingName.value) {
                      controller.nameController.text =
                          controller.nameController.text;
                    }
                  },
                  child: Icon(
                    controller.isEditingName.value ? Icons.check : Icons.edit,
                    color: AppColors.theme,
                    size: 20.sp,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
