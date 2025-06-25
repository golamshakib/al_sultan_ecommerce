import 'package:al_sultan_ecommerce/core/common/styles/custom_button.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../controller/create_post_controller.dart';
import '../widgets/post_image.dart';
import '../widgets/post_information.dart';

class CreatePostScreen extends StatelessWidget {
  CreatePostScreen({super.key});
  final controller = Get.put(CreatePostController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                Center(
                  child: CustomText(
                    text: AppText.createPost.tr,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 35.h),
                PostInformation(),
                SizedBox(height: 16.h),
                PostImage(),
                SizedBox(height: 16.h),
                Obx(
                  () =>
                      controller.isLoading.value
                          ? SpinKitWave(color: AppColors.primary, size: 30.0)
                          : CustomButton(
                            onPressed: () {
                              controller.createPost();
                            },
                            title: AppText.post.tr,
                          ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
