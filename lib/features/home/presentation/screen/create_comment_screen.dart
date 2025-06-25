import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/common/styles/custom_text_field.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/features/home/controller/comment_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_button.dart';
import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_texts.dart';

class CreateCommentScreen extends StatelessWidget {
  final String postId;
  
  CreateCommentScreen({super.key, required this.postId});
  final controller = Get.put(CommentController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppText.createComment.tr),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.h),
        child: Column(
          children: [
            SizedBox(height: 36.h),
            CustomTextField(
              controller: controller.commentController,
              hintText: AppText.createComment.tr,
              maxLine: 3,
            ),
            SizedBox(height: 8.h), // Space between text field and checkbox
            Obx(
              () => Row(
                children: [
                  Checkbox(
                    activeColor: AppColors.light,
                    value: controller.sameBrand.value,
                    onChanged: (bool? value) {
                      controller.sameBrand.value = value ?? false;
                    },
                  ),
                  CustomText(
                    text: AppText.sameBrand.tr,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.light,
                  ),
                ],
              ),
            ),
            SizedBox(height: 38.h), // Adjust spacing to maintain layout
            CustomButton(
              onPressed: () {
                controller.postComment(postId);
              },
              title: AppText.submitOffer.tr,
            ),
          ],
        ),
      ),
    );
  }
}
