import 'dart:developer';

import 'package:al_sultan_ecommerce/core/services/network_caller.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/common/styles/app_snackbar.dart';
import '../../../core/services/Auth_service.dart';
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

  @override
  void onInit() {
    super.onInit();
    fetchSellerData();
  }

  Future<void> fetchSellerData() async {
    isLoading.value = true;
    try {
      // Simulated demo data with a single Data object
      sellerReviewModel.value = SellerReviewModel(
        success: true,
        statusCode: 200,
        message: "Success",
        data: Data(
          id: "1",
          sellerName: "Jhon Deo",
          image:
              "https://images.unsplash.com/photo-1494790108377-be9c29b29330?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60",
        ),
      );
    } catch (e) {
      log("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> review(String userId) async {
    final message = reviewController.text.trim();

    if (message.isEmpty) {
      AppSnackBar.showError('Please Give Your Review');
      return;
    }

    isLoading(true);
    final Map<String, dynamic> requestBody = {
      'feedBack': message,
      'rating': selectedStar.value,
    };
    try {
      final response = await NetworkCaller().postRequest(
        '${AppUrls.reviews}/$userId',
        body: requestBody,
        token: 'Bearer ${AuthService.token}',
      );

      if (response.isSuccess) {
        AppSnackBar.showSuccess('Review has been submit Successfully');
        final bottomNavController = Get.find<BuyerNavBarController>();
        bottomNavController.changeIndex(1);
        Get.toNamed(AppRoute.buyerNavBar);
      } else {
        AppSnackBar.showError('You have already rated this user');
      }
    } catch (e) {
      AppLoggerHelper.error('Error: $e');
      AppSnackBar.showError('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
