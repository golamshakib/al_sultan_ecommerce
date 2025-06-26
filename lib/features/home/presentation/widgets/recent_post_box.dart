import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/image_path.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../language/controller/language_controller.dart';

class RecentPostBox extends StatelessWidget {
  final String name;
  final String image;
  final String brand;
  final String location;
  const RecentPostBox({
    super.key,
    required this.name,
    required this.image,
    required this.brand,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    final isArabic =
        Get.find<LanguageController>(tag: null).language.value == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.5.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.h),
          color: AppColors.white,
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.16),
              offset: Offset(0, 1),
              blurRadius: 4,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 75.w,
              height: 84.h,
              child: Image.network(
                image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(ImagePath.placeholder, fit: BoxFit.cover);
                },
              ),
            ),
            SizedBox(width: 15.w),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    isArabic
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment:
                        isArabic
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                    children: [
                      CustomText(
                        text: "${AppText.productName.tr}: ",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                      Expanded(
                        child: CustomText(
                          textOverflow: TextOverflow.ellipsis,
                          text: name,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.light,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),

                  Row(
                    mainAxisAlignment:
                        isArabic
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                    children: [
                      CustomText(
                        text: "${AppText.brand.tr}: ",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                      Expanded(
                        child: CustomText(
                          textOverflow: TextOverflow.ellipsis,
                          text: brand,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.light,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    mainAxisAlignment:
                        isArabic
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                    children: [
                      CustomText(
                        text: "${AppText.address.tr}: ",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                      Expanded(
                        child: CustomText(
                          textOverflow: TextOverflow.ellipsis,
                          text: location,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.light,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
