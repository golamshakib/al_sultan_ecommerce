import 'dart:developer';

import 'package:al_sultan_ecommerce/core/common/styles/custom_button.dart';
import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/features/authentication/presentation/widgets/bottom_width.dart';
import 'package:al_sultan_ecommerce/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/utils/constants/enums.dart';
import '../../controllers/otp_controller.dart';
import '../widgets/verify_box.dart';

class OtpScreen extends StatelessWidget {
  final bool isSignup;
  OtpScreen({super.key, required this.isSignup});

  final controller = Get.put(OtpController());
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
              text: AppText.otpVerification.tr,
              isOutfit: true,
              fontSize: 24.sp,
            ),
            SizedBox(height: 8.h),
            CustomText(
              text: AppText.otpTitle.tr,
              isOutfit: true,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.secondary,
            ),
            SizedBox(height: 12.h),
            BottomWidth(
              mainLine:
                  isSignup == true
                      ? AppText.haveAccount.tr
                      : AppText.rememberPassword.tr,
              subLine: AppText.login.tr,
              subLineOnTap: () {
                Get.toNamed(AppRoute.loginScreen, arguments: arguments);
              },
            ),
            SizedBox(height: 68.h),
            CustomText(
              text: AppText.enterOtp.tr,
              isOutfit: true,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 8.h),
            VerifyBox(),
            Spacer(),
            CustomButton(
              onPressed:
                  isSignup == true
                      ? arguments == Role.SELLER
                          ? () {
                            Get.toNamed(
                              AppRoute.locationScreen,
                              arguments: arguments,
                            );
                          }
                          : () {
                            Get.toNamed(AppRoute.buyerNavBar);
                          }
                      : () {
                        Get.toNamed(
                          AppRoute.resetPasswordScreen,
                          arguments: arguments,
                        );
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
