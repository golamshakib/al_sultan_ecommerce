import 'dart:developer';

import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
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
import '../../controllers/forget_password_controller.dart';
import '../widgets/bottom_width.dart';

class ForgetPasswordScreen extends StatelessWidget {
  ForgetPasswordScreen({super.key});
  final controller = Get.put(ForgetPasswordController());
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
              text: AppText.forget.tr,
              fontWeight: FontWeight.w600,
              fontSize: 24.sp,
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
              text: "${AppText.email.tr} ${AppText.or.tr} ${AppText.phone.tr}",
              fontSize: 16.sp,
            ),
            SizedBox(height: 8.h),
            CustomTextField(
              controller: controller.emailController,
              hintText:
                  "${AppText.enter.tr} ${AppText.email.tr} ${AppText.or.tr} ${AppText.phone.tr} ${AppText.number.tr} ",
            ),

            Spacer(),
            CustomButton(
              onPressed: () {
                Get.to(() => OtpScreen(isSignup: false), arguments: arguments);
              },
              title: AppText.next.tr,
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
