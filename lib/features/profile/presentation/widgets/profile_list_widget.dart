import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';

import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/utils/constants/app_colors.dart';

class ProfileListWidget extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback? onTap;
  final bool isButton;
  final bool switchValue;
  final ValueChanged<bool>? onSwitchChanged;
  final Color? iconColor;
  final Color? textColor;

  const ProfileListWidget({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    this.isButton = false,
    this.switchValue = false,
    this.onSwitchChanged,
    this.iconColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final child = Container(
      padding: EdgeInsets.all(12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.h),
        border: Border(
          bottom: BorderSide(
            width: 0.5.w,
            color: Color(0xff000000).withAlpha(25),
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(
                icon,
                height: 24.h,
                width: 24.w,
                fit: BoxFit.cover,
                color: iconColor ?? AppColors.primary,
              ),
              SizedBox(width: 8.w),
              CustomText(
                text: title,
                fontSize: 18.sp,
                fontWeight: FontWeight.w400,
                color: textColor ?? AppColors.textPrimary,
              ),
            ],
          ),
          isButton
              ? Transform.scale(
                scale: 0.9,
                child: Switch(
                  value: switchValue,
                  onChanged: onSwitchChanged,
                  activeColor: Colors.white,
                  inactiveThumbColor: Colors.white,
                  activeTrackColor: Colors.black,
                  // inactiveTrackColor: Colors.black,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              )
              : Icon(
                Icons.arrow_forward_ios,
                size: 20.sp,
                color: iconColor ?? AppColors.primary,
              ),
        ],
      ),
    );

    return isButton ? child : GestureDetector(onTap: onTap, child: child);
  }
}
