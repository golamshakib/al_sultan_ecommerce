import 'dart:developer';

import 'package:get/get.dart';
import '../../../core/common/styles/app_snackbar.dart';
import '../../../core/services/Auth_service.dart';
import '../../../core/services/network_caller.dart';
import '../../../core/utils/constants/app_texts.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/logging/logger.dart';
import '../model/notificaiton_model.dart'; // Note: There's a typo in the import (notificaiton -> notification)

class NotificationController extends GetxController {
  var hasNewNotification = false.obs;
  var isLoading = false.obs;
  var notificationModel = Rxn<NotificationModel>();
  var notifications = <Data>[].obs;

  var updatingNotifications = <String>{}.obs;

  void onNewNotificationReceived() {
    hasNewNotification.value = true;
    fetchNotificationData();
  }

  void clearNewNotificationFlag() {
    hasNewNotification.value = false;
  }

  Future<void> singleNotificationMark(String notificationId) async {
    // Update local state immediately (optimistic update)

    try {
      final response = await NetworkCaller().getRequest(
        "${AppUrls.notifications}/$notificationId",
        token: "Bearer ${AuthService.token}",
      );

      if (response.isSuccess) {
        // Revert if API fails
        AppSnackBar.showSuccess(AppText.markaSRead.tr);
        fetchNotificationData();
      } else {
        AppSnackBar.showError(AppText.failedMark.tr);
      }
    } catch (e, stackTrace) {
      log("Exception: $e\nStack trace: $stackTrace");
      AppLoggerHelper.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchNotificationData() async {
    isLoading.value = true;

    try {
      // Simulate network delay
      final response = await NetworkCaller().getRequest(
        AppUrls.notifications,
        token: "Bearer ${AuthService.token}",
      );

      if (response.isSuccess) {
        notificationModel.value = NotificationModel.fromJson(
          response.responseData,
        );
      }
    } catch (e) {
      log("Fetch single post error: $e");
      AppLoggerHelper.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
