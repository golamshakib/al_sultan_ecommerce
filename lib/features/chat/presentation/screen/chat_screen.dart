import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../widgets/messge_list.dart';

class ChatScreen extends StatelessWidget {
  final bool isBuyer;
  const ChatScreen({super.key, required this.isBuyer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Center(
              child: CustomText(
                text: AppText.messages.tr,
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 35.h),
            Expanded(child: MessageList(isBuyer: isBuyer)),
          ],
        ),
      ),
    );
  }
}
