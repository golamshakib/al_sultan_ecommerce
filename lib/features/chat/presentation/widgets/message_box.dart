import 'dart:io';

import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/utils/constants/image_path.dart';
import '../../controller/message_controller.dart';

class MessageBox extends StatelessWidget {
  final String title;
  final String image;
  final String subtitle;
  final String time;
  final bool isRead;
  final VoidCallback onTap;

  MessageBox({
    super.key,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isRead,
    required this.onTap,
    required this.image,
  });

  final controller = Get.find<MessageController>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 343.w,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.w),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 4,
              spreadRadius: 1,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                ValueListenableBuilder<File?>(
                  valueListenable: controller.rectangleImageNotifier,
                  builder: (context, fileImage, child) {
                    if (fileImage != null) {
                      return Image.file(
                        fileImage,
                        width: 40.w,
                        height: 40.h,
                        fit: BoxFit.cover,
                      );
                    } else if (image.isNotEmpty) {
                      return ClipOval(
                        child: Image.network(
                          image,
                          width: 40.w,
                          height: 40.h,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset(
                              ImagePath.round,
                              width: 40.w,
                              height: 40.h,
                              fit: BoxFit.cover,
                            );
                          },
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return SizedBox(
                              width: 40.w,
                              height: 40.h,
                              child: CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes !=
                                        null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            );
                          },
                        ),
                      );
                    } else {
                      return Image.asset(
                        ImagePath.round,
                        width: 40.w,
                        height: 40.h,
                        fit: BoxFit.cover,
                      );
                    }
                  },
                ),
                SizedBox(width: 16.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: title,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color.fromRGBO(45, 45, 45, 1),
                    ),
                    CustomText(
                      text: subtitle,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color.fromRGBO(99, 111, 133, 1),
                    ),
                  ],
                ),
              ],
            ),
            Column(
              children: [
                if (!isRead)
                  Container(
                    width: 8.w,
                    height: 8.w,
                    decoration: const BoxDecoration(
                      color: Color.fromRGBO(74, 144, 226, 1),
                      shape: BoxShape.circle,
                    ),
                  ),
                SizedBox(height: 4.h),
                CustomText(
                  text: time,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color.fromRGBO(99, 111, 133, 1),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
