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
        AppSnackBar.showSuccess(AppText.offerSentSuccessfully.tr);
      } else {
        AppSnackBar.showError(AppText.failedToSendOffer.tr);
      }
    } catch (e, stack) {
      AppLoggerHelper.error('Error: $e stack: $stack');
      AppSnackBar.showError(AppText.errorDuringLogin.tr);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchsSellerComment(String postId) async {
    isLoading.value = true;

    try {
      final response = await NetworkCaller().getRequest(
        "${AppUrls.detail}/$postId/offers",
        token: "Bearer ${AuthService.token}",
      );

      if (response.isSuccess) {
        commentModel.value = CommentModel.fromJson(response.responseData);
      }
    } catch (e) {
      log("Fetch single post error: $e");
      AppLoggerHelper.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchsBuyerComment(String postId) async {
    isLoading.value = true;
    try {
      final response = await NetworkCaller().getRequest(
        "${AppUrls.detail}/$postId/offers",
        token: "Bearer ${AuthService.token}",
      );

      if (response.isSuccess) {
        commentModel.value = CommentModel.fromJson(response.responseData);
      }
    } catch (e) {
      log("Fetch single post error: $e");
      AppLoggerHelper.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
