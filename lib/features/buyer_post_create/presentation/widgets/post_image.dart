import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_text.dart';
import '../../controller/create_post_controller.dart';

class PostImage extends StatelessWidget {
  final controller = Get.put(CreatePostController());

  PostImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.stock),
        borderRadius: BorderRadius.circular(21.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: AppText.uploadImage.tr,
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: 12.h),
          Obx(() {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(3, (index) {
                final imageFile = controller.selectedImages[index];
                return GestureDetector(
                  onTap: () {
                    if (imageFile == null) {
                      controller.pickImage(index);
                    } else {
                      controller.removeImage(index);
                    }
                  },
                  child:
                      imageFile == null
                          ? Container(
                            width: 90.w,
                            height: 90.h,
                            decoration: BoxDecoration(
                              color: AppColors.stock,
                              borderRadius: BorderRadius.circular(10.h),
                              border: Border.all(color: AppColors.primary),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.image_outlined),
                                SizedBox(height: 5.h),
                                CustomText(
                                  text: '${AppText.photo.tr} ${index + 1}',
                                  fontSize: 14.sp,
                                ),
                              ],
                            ),
                          )
                          : ClipRRect(
                            borderRadius: BorderRadius.circular(10.h),
                            child: Image.file(
                              imageFile,
                              fit: BoxFit.cover,
                              width: 90.w,
                              height: 90.h,
                            ),
                          ),
                );
              }),
            );
          }),
        ],
      ),
    );
  }
}
