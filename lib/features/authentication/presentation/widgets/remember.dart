import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../controllers/login_controller.dart';

class Remember extends StatelessWidget {
  const Remember({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Obx(
          () => GestureDetector(
            onTap: () {
              controller.isRemember.toggle();
            },
            child: Row(
              children: [
                Container(
                  width: 20.sp,
                  height: 20.sp,
                  margin: EdgeInsets.only(right: 8.sp),
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    border: Border.all(color: AppColors.light, width: 1.w),
                  ),
                  child:
                      controller.isRemember.value
                          ? Center(
                            child: Container(
                              width: 10.sp,
                              height: 10.sp,
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.rectangle,
                              ),
                            ),
                          )
                          : null,
                ),
                CustomText(
                  text: AppText.remember.tr,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.light,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
