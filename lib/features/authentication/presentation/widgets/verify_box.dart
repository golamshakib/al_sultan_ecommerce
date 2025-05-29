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
  VerifyBox({super.key});

  final controller = Get.find<OtpController>();

  @override
  Widget build(BuildContext context) {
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
              selectedFillColor: Color(0xffE8E8E8),
              inactiveFillColor: Colors.white,
              activeColor: AppColors.primary,
              selectedColor: Color(0xffE8E8E8),
              inactiveColor: Color(0xffE8E8E8),
              inactiveBorderWidth: 1.5.w,
            ),
            cursorColor: AppColors.primary,
            keyboardType: TextInputType.number,
            textStyle: GoogleFonts.inter(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
            ),
            enableActiveFill: true,
          ),
        ),
        SizedBox(height: 89.h),
        // Timer or Resend
        Obx(() {
          return Center(
            child:
                controller.isResendEnabled.value
                    ? GestureDetector(
                      onTap: () {
                        // controller.resendOtp();
                        controller.startTimer();
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            isOutfit: true,
                            text: AppText.receiveCode.tr,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff696969),
                          ),
                          CustomText(
                            isOutfit: true,
                            text: AppText.requestAgain.tr,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    )
                    : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                          isOutfit: true,
                          text: AppText.receiveCode.tr,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff696969),
                        ),
                        CustomText(
                          isOutfit: true,
                          text:
                              '${AppText.resendCode.tr} 00:${controller.start.value.toString().padLeft(2, '0')}',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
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
