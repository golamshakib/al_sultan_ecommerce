import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';

import '../../../../core/common/styles/custom_text.dart';

class BottomWidth extends StatelessWidget {
  final String mainLine;
  final String subLine;
  final VoidCallback subLineOnTap;

  const BottomWidth({
    super.key,
    required this.mainLine,
    required this.subLine,
    required this.subLineOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomText(
          text: mainLine,
          fontSize: 14.sp,
          color: AppColors.secondary,
          fontWeight: FontWeight.w600,
        ),
        GestureDetector(
          onTap: subLineOnTap,
          child: CustomText(
            text: " $subLine",
            fontSize: 14.sp,
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.underline,
            decorationColor: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
