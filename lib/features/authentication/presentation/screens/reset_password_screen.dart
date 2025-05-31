import 'dart:developer';

import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_button.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/common/styles/custom_text_field.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../../core/utils/constants/enums.dart';
import '../../../../routes/app_routes.dart';
import '../../controllers/reset_password_controller.dart';
import '../widgets/bottom_width.dart';

class ResetPasswordScreen extends StatelessWidget {
  ResetPasswordScreen({super.key});
  final controller = Get.put(ResetPasswordController());
  final Role arguments = Get.arguments as Role;

  @override
  Widget build(BuildContext context) {
    log("Role is $arguments");
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 120.h),
            CustomText(
              text: AppText.resetPassword.tr,
              fontWeight: FontWeight.w600,
              fontSize: 24.sp,
            ),
            SizedBox(height: 8.h),
            CustomText(
              text: AppText.resetPasswordTitle.tr,
              fontWeight: FontWeight.w400,
              fontSize: 14.sp,
              color: AppColors.secondary,
            ),
            SizedBox(height: 8.h),
            BottomWidth(
              mainLine: AppText.rememberPassword.tr,
              subLine: AppText.login.tr,
              subLineOnTap: () {
                Get.toNamed(AppRoute.loginScreen, arguments: arguments);
              },
            ),
            SizedBox(height: 60.h),
            CustomText(
              isOutfit: true,
              text: AppText.password.tr,
              fontSize: 16.sp,
            ),
            SizedBox(height: 8.h),
            Obx(
              () => CustomTextField(
                obscureText: !controller.isPasswordVisible.value,
                controller: controller.passwordController,
                hintText: AppText.enterPassword.tr,
                // validator: AppValidator.validatePassword,
                suffix: IconButton(
                  icon: Icon(
                    controller.isPasswordVisible.value
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: Color(0xff1C1C1C),
                  ),
                  onPressed: controller.togglePasswordVisibility,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            CustomText(
              isOutfit: true,
              text: "${AppText.confirm.tr} ${AppText.password.tr}",
              fontSize: 16.sp,
            ),
            SizedBox(height: 8.h),
            Obx(
              () => CustomTextField(
                obscureText: !controller.isConfirmPasswordVisible.value,
                controller: controller.confirmPasswordController,
                hintText: AppText.enterPassword.tr,
                // validator: AppValidator.validatePassword,
                suffix: IconButton(
                  icon: Icon(
                    controller.isConfirmPasswordVisible.value
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: Color(0xff1C1C1C),
                  ),
                  onPressed: controller.toggleConfirmPasswordVisibility,
                ),
              ),
            ),
            Spacer(),
            CustomButton(
              onPressed: () {
                Get.toNamed(AppRoute.loginScreen, arguments: arguments);
              },
              title: AppText.resetPasswordButton.tr,
              buttonColor: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.third, AppColors.primary],
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }
}
