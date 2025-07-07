import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/utils/constants/app_colors.dart';
import '../../../../routes/app_routes.dart';
import '../../controllers/sing_up_controller.dart';

class Terms extends StatelessWidget {
  const Terms({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SingUpController());

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Custom circular radio-style selection
        Obx(
          () => GestureDetector(
            onTap: () {
              controller.isAgreed.toggle();
            },
            child: Container(
              width: 24.sp,
              height: 24.sp,
              margin: EdgeInsets.only(right: 12.sp),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 2.w),
              ),
              child:
                  controller.isAgreed.value
                      ? Center(
                        child: Container(
                          width: 16.sp,
                          height: 16.sp,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                      )
                      : null,
            ),
          ),
        ),

        // Text with clickable terms
        Expanded(
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.dmSans(
                fontSize: 16.sp,
                color: AppColors.primary,
              ),
              children: [
                TextSpan(
                  text: "${AppText.agree.tr} ",
                  style: GoogleFonts.dmSans(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary,
                  ),
                ),
                TextSpan(
                  text: AppText.terms.tr,
                  style: GoogleFonts.dmSans(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    color: AppColors.primary,
                    decorationColor: AppColors.primary,
                  ),
                  recognizer:
                      TapGestureRecognizer()
                        ..onTap = () {
                          Get.toNamed(AppRoute.helpScreen);
                        },
                ),
                TextSpan(
                  text: " ${AppText.and.tr} ",
                  style: GoogleFonts.dmSans(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary,
                  ),
                ),
                TextSpan(
                  text: AppText.policy.tr,
                  style: GoogleFonts.dmSans(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    color: AppColors.primary,
                    decorationColor: AppColors.primary,
                  ),
                  recognizer:
                      TapGestureRecognizer()
                        ..onTap = () {
                          Get.toNamed(AppRoute.policyScreen);
                        },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
