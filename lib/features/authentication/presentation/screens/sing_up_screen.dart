import 'dart:developer';

import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/features/authentication/controllers/sing_up_controller.dart';
import 'package:al_sultan_ecommerce/features/authentication/presentation/screens/otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_button.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/common/styles/custom_text_field.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../../core/utils/constants/enums.dart';
import '../../../../routes/app_routes.dart';
import '../widgets/bottom_width.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  final controller = Get.put(SingUpController());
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
              isOutfit: true,
              text:
                  arguments == Role.BUYER
                      ? AppText.buyerSingUpTitle.tr
                      : AppText.sellerSingUpTitle.tr,
              fontWeight: FontWeight.w600,
              fontSize: 24.sp,
            ),
            SizedBox(height: 8.h),
            BottomWidth(
              mainLine: AppText.haveAccount.tr,
              subLine: AppText.login.tr,
              subLineOnTap: () {
                Get.toNamed(AppRoute.loginScreen, arguments: arguments);
              },
            ),
            SizedBox(height: 60.h),
            CustomText(isOutfit: true, text: AppText.name.tr, fontSize: 16.sp),
            SizedBox(height: 8.h),
            CustomTextField(
              controller: controller.nameController,
              hintText: "${AppText.enter.tr} ${AppText.name.tr}",
            ),
            SizedBox(height: 16.h),
            CustomText(isOutfit: true, text: AppText.email.tr, fontSize: 16.sp),
            SizedBox(height: 8.h),
            CustomTextField(
              controller: controller.emailController,
              hintText: "${AppText.enter.tr} ${AppText.email.tr}",
            ),
            SizedBox(height: 16.h),
            CustomText(isOutfit: true, text: AppText.phone.tr, fontSize: 16.sp),
            SizedBox(height: 8.h),
            CustomTextField(
              controller: controller.emailController,
              hintText:
                  "${AppText.enter.tr} ${AppText.phone.tr} ${AppText.number.tr} ",
            ),
            SizedBox(height: 16.h),
            CustomText(
              isOutfit: true,
              text: AppText.password.tr,
              fontSize: 16.sp,
            ),
            SizedBox(height: 8.h),
            Obx(
              () => CustomTextField(
                obscureText: controller.isPasswordVisible.value,
                controller: controller.passwordController,
                hintText: AppText.enterPassword.tr,
                suffix: GestureDetector(
                  child: Icon(
                    controller.isPasswordVisible.value
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: AppColors.textPrimary,
                  ),
                  onTap: () {
                    controller.togglePasswordVisibility();
                  },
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
                obscureText: controller.isConfirmPasswordVisible.value,
                controller: controller.confirmPassword,
                hintText: AppText.enterPassword.tr,
                suffix: GestureDetector(
                  child: Icon(
                    controller.isConfirmPasswordVisible.value
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: AppColors.textPrimary,
                  ),
                  onTap: () {
                    controller.toggleConfirmPasswordVisibility();
                  },
                ),
              ),
            ),
            Spacer(),
            CustomButton(
              onPressed: () {
                Get.to(() => OtpScreen(isSignup: true), arguments: arguments);
              },
              title: AppText.signUp.tr,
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
