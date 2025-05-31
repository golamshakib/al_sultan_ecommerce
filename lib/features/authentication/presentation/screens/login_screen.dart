import 'dart:developer';

import 'package:al_sultan_ecommerce/core/common/styles/custom_button.dart';
import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/common/styles/custom_text_field.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/features/authentication/controllers/login_controller.dart';
import 'package:al_sultan_ecommerce/features/authentication/presentation/widgets/bottom_width.dart';
import 'package:al_sultan_ecommerce/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/utils/constants/enums.dart';
import '../widgets/remember.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final controller = Get.put(LoginController());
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
              text:
                  arguments == Role.BUYER
                      ? AppText.buyerLoginTitle.tr
                      : AppText.sellerLoginTitle.tr,
              fontWeight: FontWeight.w600,
              fontSize: 24.sp,
            ),
            SizedBox(height: 8.h),
            BottomWidth(
              mainLine: AppText.noAccount.tr,
              subLine: AppText.signUp.tr,
              subLineOnTap: () {
                Get.toNamed(AppRoute.signUpScreen, arguments: arguments);
              },
            ),
            SizedBox(height: 60.h),
            CustomText(
              isOutfit: true,
              text: "${AppText.email.tr} ${AppText.or.tr} ${AppText.phone.tr}",
              fontSize: 16.sp,
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              controller: controller.emailController,
              hintText:
                  "${AppText.enter.tr} ${AppText.email.tr} ${AppText.or.tr} ${AppText.phone.tr} ${AppText.number.tr} ",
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Remember(),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(
                      AppRoute.forgetPasswordScreen,
                      arguments: arguments,
                    );
                  },
                  child: CustomText(
                    isOutfit: true,
                    text: "${AppText.forget.tr}?",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.primary,
                  ),
                ),
              ],
            ),
            Spacer(),
            CustomButton(
              onPressed:
                  arguments == Role.BUYER
                      ? () {
                        Get.toNamed(AppRoute.buyerNavBar);
                      }
                      : () {
                        Get.toNamed(AppRoute.sellerNavBar);
                      },
              title: AppText.login.tr,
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
