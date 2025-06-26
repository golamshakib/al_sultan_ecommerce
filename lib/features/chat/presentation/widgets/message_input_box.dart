import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/common/styles/custom_text_field.dart';
import '../../../../core/services/theme_preferance_service.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../controller/chat_screen_controller.dart';

class MessageInputBox extends StatelessWidget {
  final ChatScreenController chatController;
  final String reciverId;

  const MessageInputBox({
    super.key,
    required this.chatController,
    required this.reciverId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: ThemePreferences.currentTheme ? AppColors.black : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 5,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Plus Icon for Image Selection
              Obx(
                () => GestureDetector(
                  onTap:
                      chatController.isSending.value
                          ? null
                          : () => chatController.pickImage(),
                  child: Center(
                    child: Icon(
                      Icons.add_circle_outline,
                      size: 50.sp,
                      color:
                          chatController.isSending.value
                              ? Colors.grey
                              : AppColors.primary,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Display Selected Image
                    // Obx(
                    //   () => Container(
                    //     height: 60.h,
                    //     width: 60.h,
                    //     margin: EdgeInsets.only(bottom: 8),
                    //     decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(8),
                    //       image: DecorationImage(
                    //         image: FileImage(
                    //           File(chatController.selectedImage.value),
                    //         ),
                    //         fit: BoxFit.cover,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    SizedBox(
                      height: 50.h,
                      child: CustomTextField(
                        radius: 50.h,
                        controller: chatController.textController,
                        onChanged: (p0) {
                          chatController.showSendbox();
                        },
                        hintText: AppText.typeMessage.tr,
                        minLine: 1,
                        maxLine: 3,
                        enabled: !chatController.isSending.value,
                      ),
                    ),
                  ],
                ),
              ),
              Obx(
                () => GestureDetector(
                  onTap:
                      chatController.isSending.value
                          ? null
                          : () => chatController.sendMessage(
                            message: chatController.textController.text,
                            reciverId: reciverId,
                          ),
                  child:
                      chatController.isSending.value
                          ? SizedBox(
                            width: 50.sp,
                            height: 50.sp,
                            child: CircularProgressIndicator(
                              strokeWidth: 3.w,
                              color: AppColors.primary,
                            ),
                          )
                          : Icon(
                            Icons.send,
                            size: 50.sp,
                            color: AppColors.primary,
                          ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
