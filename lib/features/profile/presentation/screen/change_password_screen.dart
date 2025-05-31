import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../../../../core/common/styles/custom_button.dart';
import '../../../../core/common/styles/custom_text_field.dart';
import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../../core/utils/validators/app_validator.dart';
import '../../controller/password_controller.dart';

class ChangePasswordScreen extends StatelessWidget {
  ChangePasswordScreen({super.key});
  final controller = Get.put(PasswordController());
  final changePasswordFormKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppText.passwordManager.tr),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Form(
          key: changePasswordFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "${AppText.current.tr} ${AppText.password.tr}",
                fontSize: 16.sp,
              ),
              SizedBox(height: 10.h),
              Obx(
                () => CustomTextField(
                  obscureText: controller.isOldPasswordVisible.value,
                  controller: controller.currentPasswordController,
                  hintText: AppText.enterPassword.tr,
                  prefixIcon: Icon(Icons.lock_outline),
                  suffix: GestureDetector(
                    child: Icon(
                      controller.isOldPasswordVisible.value
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: Color(0xff1C1C1C),
                    ),
                    onTap: () {
                      controller.toggleOldPasswordVisibility();
                    },
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              CustomText(
                text: "${AppText.new1.tr} ${AppText.password.tr}",
                fontSize: 16.sp,
              ),
              SizedBox(height: 10.h),
              Obx(
                () => CustomTextField(
                  validator: (value) => AppValidator.validatePassword(value),
                  obscureText: controller.isNewPasswordVisible.value,
                  controller: controller.newPasswordController,
                  hintText: AppText.enterPassword.tr,
                  prefixIcon: Icon(Icons.lock_outline),
                  suffix: GestureDetector(
                    child: Icon(
                      controller.isNewPasswordVisible.value
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: Color(0xff1C1C1C),
                    ),
                    onTap: () {
                      controller.toggleNewPasswordVisibility();
                    },
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              CustomText(
                text: "${AppText.confirm.tr} ${AppText.password.tr}",
                fontSize: 16.sp,
              ),
              SizedBox(height: 10.h),
              Obx(
                () => CustomTextField(
                  validator: (value) => AppValidator.validatePassword(value),
                  obscureText: controller.isConfirmPasswordVisible.value,
                  controller: controller.confirmPasswordController,
                  prefixIcon: Icon(Icons.lock_outline),
                  hintText: AppText.enterPassword.tr,
                  suffix: GestureDetector(
                    child: Icon(
                      controller.isConfirmPasswordVisible.value
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: Color(0xff1C1C1C),
                    ),
                    onTap: () {
                      controller.toggleConfirmPasswordVisibility();
                    },
                  ),
                ),
              ),
              Spacer(),
              Obx(
                () => Center(
                  child:
                      controller.isLoading.value
                          ? SpinKitWave(color: AppColors.primary, size: 30.0)
                          : CustomButton(
                            onPressed: () {
                              if (changePasswordFormKey.currentState!
                                  .validate()) {
                                controller.changePassword();
                              }
                            },
                            title: AppText.saveChanges.tr,
                          ),
                ),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}
