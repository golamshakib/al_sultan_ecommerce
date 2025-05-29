import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/utils/constants/app_colors.dart';
import '../../../../core/common/styles/custom_button.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/services/Auth_service.dart';

class DeleteBottomSheet extends StatelessWidget {
  const DeleteBottomSheet({super.key});

  static void showDeleteBottomSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.all(20.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 24.h),
              CustomText(
                text: AppText.delete.tr,
                fontSize: 18.sp,
                color: Color(0xff242424),
              ),
              SizedBox(height: 12.h),
              Divider(color: Color(0xff000000).withAlpha(25)),
              SizedBox(height: 12.h),
              CustomText(
                textAlign: TextAlign.center,
                text: AppText.areDelete.tr,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff797979),
              ),
              SizedBox(height: 40.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      buttonColor: AppColors.white,
                      buttonTextColor: AppColors.textSecondary,
                      borderColor: AppColors.primary,
                      radius: 78.h,
                      onPressed: () {
                        Get.back();
                      },
                      title: AppText.cancel.tr,
                    ),
                  ),
                  SizedBox(width: 11.w),
                  Expanded(
                    child: CustomButton(
                      radius: 78.h,
                      onPressed: () {
                        AuthService.logoutUser();
                      },
                      title: AppText.yesDelete.tr,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.shrink();
  }
}
