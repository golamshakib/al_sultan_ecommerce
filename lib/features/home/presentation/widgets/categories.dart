import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      AppText.electronics,
      AppText.food,
      AppText.clothing,
      AppText.home,
      AppText.health,
      AppText.sports,
      AppText.car,
      AppText.construction,
      AppText.pharmacy,
    ];

    return Column(
      children: [
        Column(
          children: List.generate(
            3,
            (i) => Row(
              children: List.generate(3, (j) {
                final index = i * 3 + j;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: j < 2 ? 12.w : 0,
                      bottom: 12.h,
                    ),
                    child: Container(
                      height: 80.h,
                      padding: EdgeInsets.all(4.h),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(8.h),
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: CustomText(
                          textAlign: TextAlign.center,
                          text: categories[index].tr,
                          fontSize: 14.sp,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
        // SizedBox(height: 12.h),
        Container(
          height: 40.h,
          padding: EdgeInsets.all(4.h),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(8.h),
          ),
          child: Align(
            alignment: Alignment.center,
            child: CustomText(
              textAlign: TextAlign.center,
              text: AppText.logistics.tr,
              fontSize: 14.sp,
              color: AppColors.white,
            ),
          ),
        ),
      ],
    );
  }
}
