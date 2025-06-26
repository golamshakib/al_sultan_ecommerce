// message_list.dart
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/constants/image_path.dart';
import '../../controller/message_controller.dart';
import '../screen/chat_inbox_screens.dart';
import 'message_box.dart';
import 'package:shimmer/shimmer.dart';

class MessageList extends StatelessWidget {
  final bool isBuyer;
  final controller = Get.find<MessageController>();
  MessageList({super.key, required this.isBuyer});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getChartList();
    });
    return Obx(() {
      if (controller.isLoading.value) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: ListView.separated(
            itemCount: 5,
            shrinkWrap: true,
            separatorBuilder: (_, __) => SizedBox(height: 10.h),
            itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            height: 16.h,
                            color: Colors.white,
                          ),
                          SizedBox(height: 6.h),
                          Container(
                            width: double.infinity,
                            height: 14.h,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      }

      final chatData = controller.chartModel.value?.data ?? [];
      return ListView.separated(
        itemCount: chatData.length,
        shrinkWrap: true,
        separatorBuilder: (_, __) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          final message = chatData[index];
          final user = message.user;

          return MessageBox(
            title: user?.name ?? '',
            subtitle: message.lastMessage ?? '',
            time: controller.formatTime(message.lastMessageDate),
            image:
                user?.image?.isNotEmpty == true
                    ? user!.image!
                    : ImagePath.round,
            onTap: () {
              Get.to(
                () => ChatInboxScreen(
                  isBuyer: isBuyer,
                  user2ndId: message.user?.id ?? '',
                  userName: message.user?.name ?? '',
                  profileImage:
                      message.user?.image?.isNotEmpty == true
                          ? message.user!.image!
                          : ImagePath.round,
                ),
              );
            },
          );
        },
      );
    });
  }
}
