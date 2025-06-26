import 'dart:developer';

import 'package:al_sultan_ecommerce/core/services/network_caller.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/common/styles/app_snackbar.dart';
import '../../../core/services/Auth_service.dart';
import '../../../core/utils/constants/app_texts.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/logging/logger.dart';
import '../../../routes/app_routes.dart';
import '../../nav_bar/controllers/buyer_nav_bar_controller.dart';
import '../model/seller_review_model.dart';

class SellerReviewController extends GetxController {
  var sellerReviewModel = Rxn<SellerReviewModel>();
  final reviewController = TextEditingController();
  var selectedStar = 5.obs;
  RxBool isLoading = false.obs;

  Future<void> fetchSellerData(String userId) async {
    isLoading.value = true;
    try {
      final response = await NetworkCaller().getRequest(
        "${AppUrls.seller}/$userId",
        token: "Bearer ${AuthService.token}",
      );

      if (response.isSuccess) {
        sellerReviewModel.value = SellerReviewModel.fromJson(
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

  Future<void> review(String userId) async {
    final message = reviewController.text.trim();

    if (message.isEmpty) {
      AppSnackBar.showError(AppText.pleaseGiveReview.tr);
      return;
    }

    isLoading(true);
    final Map<String, dynamic> requestBody = {
      'feedBack': message,
      'rating': selectedStar.value,
    };
    try {
      final response = await NetworkCaller().postRequest(
        '${AppUrls.reviews}/$userId/create',
        body: requestBody,
        token: 'Bearer ${AuthService.token}',
      );

      if (response.isSuccess) {
        AppSnackBar.showSuccess(AppText.reviewSubmittedSuccess.tr);
        final bottomNavController = Get.find<BuyerNavBarController>();
        bottomNavController.changeIndex(1);
        Get.toNamed(AppRoute.buyerNavBar);
      } else if (response.statusCode == 409) {
        AppSnackBar.showError(AppText.alreadyRatedUser.tr);
      } else {
        AppSnackBar.showError(AppText.failedReview.tr);
      }
    } catch (e) {
      AppLoggerHelper.error('Error: $e');
      AppSnackBar.showError(AppText.errorOccurred.tr);
    } finally {
      isLoading.value = false;
    }
  }
}
