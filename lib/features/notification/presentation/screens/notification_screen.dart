import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../controller/notification_controller.dart';
import '../widgets/notification_list.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});
  final notificationController = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppText.notifications.tr),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: notificationController.fetchNotificationData,
                child: NotificationList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
