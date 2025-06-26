import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../controller/notification_controller.dart';
import 'notification_box.dart';

class NotificationList extends StatelessWidget {
  final NotificationController notificationController = Get.find();

  String formatTimeAgo(String createdAt) {
    try {
      final createdDate = DateTime.parse(createdAt);
      final now = DateTime.now();
      final difference = now.difference(createdDate);

      if (difference.inSeconds < 60) {
        return '${difference.inSeconds}s';
      } else if (difference.inMinutes < 60) {
        return '${difference.inMinutes} min';
      } else if (difference.inHours < 24) {
        return '${difference.inHours} ${AppText.hour.tr}';
      } else if (difference.inHours < 48) {
        return AppText.yesterday.tr;
      } else {
        return DateFormat('dd MMM yyyy').format(createdDate);
      }
    } catch (e) {
      return '';
    }
  }

  NotificationList({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notificationController.fetchNotificationData();
    });
    return Obx(() {
      if (notificationController.isLoading.value) {
        return ListView.separated(
          separatorBuilder: (context, index) => SizedBox(height: 10.h),
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemCount: 5, // Show 5 shimmer placeholders
          itemBuilder: (context, index) {
            return Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 200.w,
                      height: 20.h,
                      color: Colors.grey[300],
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      width: double.infinity,
                      height: 16.h,
                      color: Colors.grey[300],
                    ),
                    SizedBox(height: 8.h),
                    Container(
                      width: 100.w,
                      height: 16.h,
                      color: Colors.grey[300],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }

      if (notificationController.notificationModel.value == null) {
        return Center(
          child: CustomText(
            text: AppText.noNotifications.tr,
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
          ),
        );
      }

      final notifications =
          notificationController.notificationModel.value?.data;
      // Check if notifications is null or empty
      if (notifications == null || notifications.isEmpty) {
        return Center(
          child: CustomText(
            text: AppText.noNotifications.tr,
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
          ),
        );
      }

      return Column(
        children: [
          Expanded(
            child: ListView.separated(
              separatorBuilder: (context, index) => SizedBox(height: 0.h),
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemCount: notifications.length, // Safe to access length now
              itemBuilder: (context, index) {
                final notification = notifications[index]; // Safe to index now
                return NotificationBox(
                  title: notification.title ?? '',
                  subtitle: notification.body ?? '',
                  time: formatTimeAgo(notification.createdAt ?? ''),
                  isRead: notification.isRead ?? false,
                  onTap: () {
                    notificationController.singleNotificationMark(
                      notification.id!,
                    );
                  },
                );
              },
            ),
          ),
        ],
      );
    });
  }
}
