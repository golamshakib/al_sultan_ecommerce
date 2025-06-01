import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/common/styles/app_snackbar.dart';
import '../model/notificaiton_model.dart'; // Note: There's a typo in the import (notificaiton -> notification)

class NotificationController extends GetxController {
  var hasNewNotification = false.obs;
  var isLoading = false.obs;
  var notificationModel = Rxn<NotificationModel>();
  var notifications = <NotificationData>[].obs;
  var updatingNotifications = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotificationData();
  }

  void onNewNotificationReceived() {
    hasNewNotification.value = true;
    fetchNotificationData();
  }

  void clearNewNotificationFlag() {
    hasNewNotification.value = false;
  }

  Future<void> singleNotificationMark(
    String notificationId,
    BuildContext context,
  ) async {
    // Update local state immediately (optimistic update)
    final index = notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      notifications[index].read = true;
      notifications.refresh();
      AppSnackBar.showSuccess(AppText.notificationRead.tr);
    }
  }

  Future<void> fetchNotificationData() async {
    try {
      isLoading.value = true;

      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Create demo data
      final demoNotifications = NotificationModel(
        success: true,
        statusCode: 200,
        message: "Notifications fetched successfully",
        data: NotificationDataWrapper(
          meta: Meta(page: 1, limit: 10, total: 3, totalPage: 1),
          data: [
            NotificationData(
              id: "notif_001",
              title: "Welcome to our app!",
              body:
                  "Thank you for joining our community. Explore new features now!",
              senderId: "system_001",
              createdAt:
                  DateTime.now()
                      .subtract(const Duration(days: 1))
                      .toIso8601String(),
              read: false,
            ),
            NotificationData(
              id: "notif_002",
              title: "New Feature Released",
              body: "Check out our new sharing feature in the latest update.",
              senderId: "system_001",
              createdAt:
                  DateTime.now()
                      .subtract(const Duration(hours: 12))
                      .toIso8601String(),
              read: false,
            ),
            NotificationData(
              id: "notif_003",
              title: "Profile Update Reminder",
              body:
                  "Complete your profile to get personalized recommendations.",
              senderId: "system_001",
              createdAt:
                  DateTime.now()
                      .subtract(const Duration(hours: 100))
                      .toIso8601String(),
              read: true,
            ),
          ],
        ),
      );

      // Update controller state
      notificationModel.value = demoNotifications;
      notifications.assignAll(demoNotifications.data?.data ?? []);

      // Update hasNewNotification based on unread notifications
      hasNewNotification.value = notifications.any(
        (notification) => notification.read == false,
      );
    } catch (e) {
      AppSnackBar.showError("Failed to fetch notifications: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
