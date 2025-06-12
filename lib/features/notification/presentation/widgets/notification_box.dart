import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';

import '../../../../core/common/styles/custom_text.dart';

class NotificationBox extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;

  final bool isRead;
  final VoidCallback onTap;

  const NotificationBox({
    super.key,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isRead,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8.w),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: isRead ? Color(0xffE8E7E7).withAlpha(40) : Color(0xffE8E7E7),
          borderRadius: BorderRadius.circular(8.w),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 4,
              spreadRadius: 1,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Notification icon with loading state
                Icon(
                  Icons.notifications,
                  size: 24.sp,
                  color: isRead ? Color(0xffB5B2B2) : AppColors.primary,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: title,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 4.w),
                      CustomText(
                        textOverflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        text: subtitle,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: isRead ? AppColors.light : Color(0xFF696666),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      textOverflow: TextOverflow.ellipsis,
                      text: time,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: isRead ? AppColors.light : AppColors.primary,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
