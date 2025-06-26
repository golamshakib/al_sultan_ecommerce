import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/widgets/custom_app_bar.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../language/controller/language_controller.dart';
import '../widgets/seller_information_list.dart';

class ClosePostScreen extends StatelessWidget {
  final String postId;
  const ClosePostScreen({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    final isArabic =
        Get.find<LanguageController>(tag: null).language.value == 'ar';
    return Scaffold(
      appBar: CustomAppBar(title: AppText.sellerDetails.tr),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Directionality(
            textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: Column(
              children: [
                SizedBox(height: 10.h),
                Expanded(
                  child: SellerInformationList(isBuyer: true, postId: postId),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
