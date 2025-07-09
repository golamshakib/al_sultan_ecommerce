import 'dart:developer';

import 'package:al_sultan_ecommerce/core/models/response_data.dart';
import 'package:get/get.dart';
import '../../../core/common/styles/app_snackbar.dart';
import '../../../core/services/Auth_service.dart';
import '../../../core/services/network_caller.dart';
import '../../../core/utils/constants/app_texts.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/logging/logger.dart';
import '../../buyer_post/presentation/screen/close_post_screen.dart';
import '../model/recent_post_model.dart';
import '../model/single_recent_post_model.dart';

class RecentPostController extends GetxController {
  var recentPostModel = Rxn<RecentPostModel>();
  var singleRecentPostModel = Rxn<SingleRecentPostModel>();
  var isLoading = false.obs;

  Future<void> fetchRecentPostData(bool isBuyer) async {
    isLoading.value = true;
    try {
      // Declare response outside the conditional blocks
      ResponseData response;
      if (isBuyer == true) {
        response = await NetworkCaller().getRequest(
          AppUrls.myPost,
          token: "Bearer ${AuthService.token}",
        );
      } else {
        response = await NetworkCaller().getRequest(
          AppUrls.forSeller,
          token: "Bearer ${AuthService.token}",
        );
      }

      if (response.isSuccess) {
        recentPostModel.value = RecentPostModel.fromJson(response.responseData);
      }
    } catch (e) {
      log("Fetch recent posts error: $e");
      AppLoggerHelper.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchSingleRecentPostData(String postId) async {
    isLoading.value = true;
    try {
      final response = await NetworkCaller().getRequest(
        "${AppUrls.detail}/$postId",
        token: "Bearer ${AuthService.token}",
      );

      if (response.isSuccess) {
        singleRecentPostModel.value = SingleRecentPostModel.fromJson(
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

  Future<void> closePost(String postId) async {
    isLoading.value == true;

    try {
      final response = await NetworkCaller().putRequest(
        '${AppUrls.detail}/$postId/close',
        body: {},
        token: 'Bearer ${AuthService.token}',
      );
      if (response.isSuccess) {
        AppSnackBar.showSuccess(AppText.closePostSuccessful.tr);
        Get.to(() => ClosePostScreen(postId: postId));
      } else {
        AppSnackBar.showError(AppText.failedToClose.tr);
      }
    } catch (e) {
      AppLoggerHelper.error('Error: $e');
      AppSnackBar.showError(AppText.errorOccurred.tr);
    } finally {
      isLoading.value = false;
    }
  }
}
