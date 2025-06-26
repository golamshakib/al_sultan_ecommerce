import 'dart:developer';
import 'dart:io';

import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/features/nav_bar/controllers/buyer_nav_bar_controller.dart';
import 'package:al_sultan_ecommerce/features/nav_bar/controllers/seller_nav_bar_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/services/Auth_service.dart';
// import '../../../../core/utils/constants/app_sizes.dart';
import '../../../../core/utils/constants/image_path.dart';

import '../../../../routes/app_routes.dart';
import '../../controller/chat_screen_controller.dart';
import '../../controller/message_controller.dart';
import '../widgets/message_input_box.dart';
import '../widgets/message_sent_by_me.dart';
import '../widgets/recived_message.dart';

class ChatInboxScreen extends StatelessWidget {
  ChatInboxScreen({
    super.key,
    required this.user2ndId,
    required this.userName,
    required this.profileImage,
    this.role,
    required this.isBuyer,
  }) {
    chatController.createChatRoom(user2Id: user2ndId);
  }

  final String user2ndId;
  final String userName;
  final String profileImage;
  final String? role;
  final bool isBuyer;

  final ChatScreenController chatController = Get.find<ChatScreenController>();
  final controller = Get.put(MessageController());

  @override
  Widget build(BuildContext context) {
    final userId = AuthService.userID;

    // Dynamically get the screen height and width using MediaQuery
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          height: screenHeight,
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(width: screenWidth * 0.04),
                  GestureDetector(
                    onTap: () {
                      if (isBuyer == true) {
                        final bottomNavController =
                            Get.find<BuyerNavBarController>();
                        bottomNavController.changeIndex(3);
                        Get.toNamed(AppRoute.buyerNavBar);
                      } else {
                        final bottomNavController =
                            Get.find<SellerNavBarController>();
                        bottomNavController.changeIndex(1);
                        Get.toNamed(AppRoute.sellerNavBar);
                      }
                    },
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: Color(0xff636F85),
                      size: 24.sp,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.02),
                  GestureDetector(
                    child: SizedBox(
                      height: screenHeight * 0.07,
                      width: screenWidth * 0.12,
                      child: CircleAvatar(
                        backgroundImage:
                            profileImage.isNotEmpty
                                ? NetworkImage(profileImage)
                                : AssetImage(ImagePath.round),
                      ),
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.02),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ],
              ),
              Expanded(
                child: Obx(() {
                  if (chatController.messages.isNotEmpty) {
                    Future.delayed(Duration(milliseconds: 200), () {
                      chatController.viewMessage();
                    });
                  }
                  return ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 16,
                    ),
                    itemCount: chatController.messages.length,
                    itemBuilder: (context, index) {
                      final message =
                          chatController.messages.reversed.toList()[index];
                      log(message.toString());
                      return message["senderId"] == userId
                          ? MessageSentByMe(
                            message: message['content'],
                            time: message['updatedAt'],
                            image:
                                (message["file"] != null &&
                                        message["file"].isNotEmpty)
                                    ? message["file"]
                                    : "",
                          )
                          : ReceivedMessage(
                            message: message['content'],
                            time: message['updatedAt'],
                            image:
                                (message["file"] != null &&
                                        message["file"].isNotEmpty)
                                    ? message["file"]
                                    : "",
                          );
                    },
                  );
                }),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Obx(
                  () =>
                      chatController.selectedImage.isNotEmpty
                          ? Padding(
                            padding: EdgeInsets.only(left: screenWidth * 0.04),
                            child: Stack(
                              children: [
                                Container(
                                  height: screenHeight * 0.1,
                                  width: screenWidth * 0.25,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    image: DecorationImage(
                                      image: FileImage(
                                        File(
                                          chatController.selectedImage.value,
                                        ),
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  right: 1,
                                  top: 2,
                                  child: GestureDetector(
                                    onTap: () {
                                      chatController.selectedImage.value = "";
                                    },
                                    child: Icon(
                                      Icons.close,
                                      color: Colors.red,
                                      shadows: [Shadow()],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                          : SizedBox.shrink(),
                ),
              ),
              SizedBox(height: 10),
              MessageInputBox(
                chatController: chatController,
                reciverId: user2ndId,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
