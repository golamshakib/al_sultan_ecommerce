import 'dart:developer';
import 'package:flutter/services.dart'; // Required for inputFormatters
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/validators/app_validator.dart';
import 'package:al_sultan_ecommerce/features/authentication/controllers/sing_up_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../../../../core/common/styles/app_snackbar.dart';
import '../../../../core/common/styles/custom_button.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/common/styles/custom_text_field.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../../core/utils/constants/enums.dart';
import '../../../../routes/app_routes.dart';
import '../widgets/bottom_width.dart';
import '../widgets/terms.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  final controller = Get.put(SingUpController());
  final Role arguments = Get.arguments as Role;

  @override
  Widget build(BuildContext context) {
    log("Role is $arguments");
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: controller.signUpFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 120.h),
                CustomText(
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
                CustomText(text: AppText.name.tr, fontSize: 16.sp),
                SizedBox(height: 8.h),
                CustomTextField(
                  validator: AppValidator.validateName,
                  controller: controller.nameController,
                  hintText: '${AppText.enter.tr} ${AppText.name.tr}',
                  keyboardType: TextInputType.name, // Text-friendly keyboard
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'[a-zA-Z\s]'), // Allow letters and spaces
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                CustomText(text: AppText.email.tr, fontSize: 16.sp),
                SizedBox(height: 8.h),
                CustomTextField(
                  validator: AppValidator.validateEmail,
                  controller: controller.emailController,
                  hintText: '${AppText.enter.tr} ${AppText.email.tr}',
                ),
                SizedBox(height: 16.h),
                CustomText(text: AppText.phone.tr, fontSize: 16.sp),
                SizedBox(height: 8.h),
                CustomTextField(
                  validator: AppValidator.validatePhoneNumber,
                  controller: controller.phoneController,
                  hintText:
                      '${AppText.enter.tr} ${AppText.phone.tr} ${AppText.number.tr}',
                  keyboardType: TextInputType.phone, // Numeric keypad
                  inputFormatters: [
                    FilteringTextInputFormatter
                        .digitsOnly, // Only digits (no letters, symbols, or spaces)
                  ],
                ),
                SizedBox(height: 16.h),
                CustomText(text: AppText.password.tr, fontSize: 16.sp),
                SizedBox(height: 8.h),
                Obx(
                  () => CustomTextField(
                    validator: AppValidator.validatePassword,
                    obscureText: controller.isPasswordVisible.value,
                    controller: controller.passwordController,
                    hintText: AppText.enterPassword.tr,
                    suffix: GestureDetector(
                      child: Icon(
                        controller.isPasswordVisible.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility,
                        color: AppColors.light,
                      ),
                      onTap: () {
                        controller.togglePasswordVisibility();
                      },
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                CustomText(
                  text: '${AppText.confirm.tr} ${AppText.password.tr}',
                  fontSize: 16.sp,
                ),
                SizedBox(height: 8.h),
                Obx(
                  () => CustomTextField(
                    validator:
                        (value) => AppValidator.validateConfirmPassword(
                          value,
                          controller.passwordController.text,
                        ),
                    obscureText: controller.isConfirmPasswordVisible.value,
                    controller: controller.confirmPasswordController,
                    hintText: AppText.enterPassword.tr,
                    suffix: GestureDetector(
                      child: Icon(
                        controller.isConfirmPasswordVisible.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility,
                        color: AppColors.light,
                      ),
                      onTap: () {
                        controller.toggleConfirmPasswordVisibility();
                      },
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Terms(),
                SizedBox(height: 81.h),
                Obx(
                  () =>
                      controller.isLoading.value
                          ? SpinKitWave(color: AppColors.primary, size: 30.0)
                          : CustomButton(
                            onPressed: () {
                              if (controller.signUpFormKey.currentState!
                                  .validate()) {
                                if (controller.isAgreed.value) {
                                  controller.completeRegistration(
                                    arguments.toString().split('.').last,
                                    arguments,
                                  );
                                } else {
                                  AppSnackBar.showError(AppText.accpetTerms.tr);
                                }
                              }
                            },
                            title: AppText.signUp.tr,
                            buttonColor: AppColors.primary,
                          ),
                ),
                SizedBox(height: 16.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
