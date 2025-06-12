import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/image_path.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SellerInformationBox extends StatelessWidget {
  final String seller;
  final String image;
  final String shopName;
  final String location;
  const SellerInformationBox({
    super.key,
    required this.seller,
    required this.image,
    required this.shopName,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.5.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.h),
        color: Color(0xffFFFFFF),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.16), // Equivalent to #00000029
            offset: Offset(0, 1), // x: 0px, y: 1px
            blurRadius: 4, // 4px blur
            spreadRadius: 0, // 0px spread
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 45.w,
            height: 45.h,
            child: ClipOval(
              child: Image.network(
                image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(ImagePath.placeholder, fit: BoxFit.cover);
                },
              ),
            ),
          ),
          SizedBox(width: 15.w),
          Expanded(
            // Add Expanded here
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomText(
                      text: "${AppText.sellerTitle.tr}: ",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    Expanded(
                      child: CustomText(
                        textOverflow: TextOverflow.ellipsis,
                        text: seller,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.light,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    CustomText(
                      text: "${AppText.shopName.tr}: ",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    CustomText(
                      text: shopName,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.light,
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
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
    );
  }
}
