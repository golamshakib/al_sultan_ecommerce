import 'dart:developer';

import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../core/common/styles/custom_text.dart';
import 'view_image_screen.dart';

class ReceivedMessage extends StatelessWidget {
  final String message;
  final String time;
  final String? image;

  const ReceivedMessage({
    super.key,
    required this.message,
    required this.time,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    log("showing image : $image");
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (image != null) ...[
            if (image!.isNotEmpty) ...[
              GestureDetector(
                onTap: () => Get.to(() => ViewImageScreen(imageUrl: image)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.h),
                  child: Image.network(
                    image!,
                    width: 200.w,
                    height: 200.h,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ],
          if (message.isNotEmpty) ...[
            Container(
              margin: EdgeInsets.symmetric(vertical: 4.h),
              padding: EdgeInsets.all(8.h),
              constraints: BoxConstraints(maxWidth: 260.w),
              decoration: BoxDecoration(
                color: AppColors.stock,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(0.h),
                  topRight: Radius.circular(8.h),
                  bottomLeft: Radius.circular(8.h),
                  bottomRight: Radius.circular(8.h),
                ),
              ),
              child: CustomText(
                text: message,
                color: AppColors.primary,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
          CustomText(
            text: _formatTimestamp(time),
            color: Colors.black,
            fontSize: 12.sp,
          ),
          SizedBox(height: 8.h),
        ],
      ),
    );
  }

  String _formatTimestamp(String timestamp) {
    try {
      DateTime dateTime = DateTime.parse(timestamp).toLocal();
      return DateFormat('h:mm a').format(dateTime);
    } catch (e) {
      debugPrint("Error parsing timestamp: $e");
      return timestamp;
    }
  }
}
