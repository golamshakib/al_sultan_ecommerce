import 'dart:developer';

import 'package:get/get.dart';

import '../../../core/services/Auth_service.dart';
import '../../../core/services/network_caller.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/logging/logger.dart';
import '../model/seller_details_model.dart';

class SellerDetailsController extends GetxController {
  var sellerDetailsModel = Rxn<SellerDetailsModel>();
  // var singleRecentPostModel = Rxn<SingleRecentPostModel>();
  var isLoading = false.obs;

  Future<void> fetchSellerData(String postId) async {
    isLoading.value = true;

    try {
      final response = await NetworkCaller().getRequest(
        "${AppUrls.detail}/$postId/who-offers",
        token: "Bearer ${AuthService.token}",
      );

      if (response.isSuccess) {
        sellerDetailsModel.value = SellerDetailsModel.fromJson(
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
}
