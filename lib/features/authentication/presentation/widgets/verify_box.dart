import 'dart:developer';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../controllers/otp_controller.dart';

class VerifyBox extends StatelessWidget {
  final String userId;
  const VerifyBox({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OtpController(userId: userId));
    log('VerifyBox built with userId: $userId');

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 3.5.w),
          child: PinCodeTextField(
            appContext: context,
            length: 6,
            onChanged: (value) {},
            controller: controller.otpController,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(4.h),
              fieldHeight: 49.h,
              fieldWidth: 48.w,
              activeFillColor: AppColors.primary,
              selectedFillColor: AppColors.light,
              inactiveFillColor: Colors.white,
              activeColor: AppColors.primary,
              selectedColor: AppColors.light,
              inactiveColor: const Color(0xffE8E8E8),
              inactiveBorderWidth: 1.5.w,
            ),
            cursorColor: AppColors.primary,
            keyboardType: TextInputType.number,
            textStyle: GoogleFonts.poppins(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
            ),
            enableActiveFill: true,
          ),
        ),
        SizedBox(height: 10.h),
        Obx(() {
          return Center(
            child:
                controller.isResendEnabled.value
                    ? GestureDetector(
                      onTap: () {
                        log('Resend OTP tapped');
                        controller.resendOtp();
                      },
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 4.0,
                        children: [
                          CustomText(
                            text: AppText.receiveCode.tr,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.light,
                          ),
                          CustomText(
                            text: AppText.requestAgain.tr,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    )
                    : Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 4.0,
                      children: [
                        CustomText(
                          text: AppText.receiveCode.tr,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff696969),
                        ),
                        CustomText(
                          text:
                              '${AppText.resendCode.tr} 00:${controller.start.value.toString().padLeft(2, '0')}',
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
          );
        }),
      ],
    );
  }
}
