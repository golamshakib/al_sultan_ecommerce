import 'dart:developer';

import 'package:al_sultan_ecommerce/core/common/styles/app_snackbar.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/features/nav_bar/controllers/seller_nav_bar_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/services/Auth_service.dart';
import '../../../core/services/network_caller.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/logging/logger.dart';
import '../../../routes/app_routes.dart';
import '../model/comment_model.dart';

class CommentController extends GetxController {
  var commentModel = Rxn<CommentModel>();
  var isLoading = false.obs;
  var sameBrand = false.obs;
  final commentController = TextEditingController();

  Future<void> postComment(String postId) async {
    final comment = commentController.text.trim();
    isLoading.value = true;
    if (comment.isEmpty) {
      AppSnackBar.showError(AppText.enterComment.tr);
    }

    final Map<String, dynamic> requestBody = {
      'offerDetail': comment,
      "isSameBrand": sameBrand.value,
    };
    try {
      final response = await NetworkCaller().postRequest(
        "${AppUrls.detail}/$postId/create-offer",
        token: "Bearer ${AuthService.token}",
        body: requestBody,
      );
      if (response.isSuccess) {
        final bottomNavController = Get.find<SellerNavBarController>();
        bottomNavController.changeIndex(0);
        Get.toNamed(AppRoute.sellerNavBar);
        AppSnackBar.showSuccess("Offer Has been Send Succesfully");
      } else {
        AppSnackBar.showError("Failed to send Offer");
      }
    } catch (e, stack) {
      AppLoggerHelper.error('Error: $e stack: $stack');
      AppSnackBar.showError(AppText.errorDuringLogin.tr);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchsSellerComment() async {
    isLoading.value = true;
    try {
      // Simulated demo data
      commentModel.value = CommentModel(
        success: true,
        statusCode: 200,
        message: "Tool fetched successfully",
        data: [
          Data(
            id: "682dd91cd7b33eb03190063b",
            name: "Md Rakib",
            distance: 2,
            brand: "mobile",
            comment: "Mori ja tui",
          ),
        ],
      );
    } catch (e) {
      // Handle error if needed
      log("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchsBuyerComment() async {
    isLoading.value = true;
    try {
      // Simulated demo data
      commentModel.value = CommentModel(
        success: true,
        statusCode: 200,
        message: "Tool fetched successfully",
        data: [
          Data(
            id: "682dd91cd7b33eb03190063b",
            name: "Md Rakib",
            distance: 2,
            brand: "mobile",
            comment: "Mori ja tui",
            sameBrand: true,
          ),
          Data(
            id: "682dd91cd7b33eb03190063b",
            name: "Md Rakib",
            distance: 5,
            brand: "mobile",
            comment: "GOri Nam",
            sameBrand: false,
          ),
        ],
      );
    } catch (e) {
      // Handle error if needed
      log("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
