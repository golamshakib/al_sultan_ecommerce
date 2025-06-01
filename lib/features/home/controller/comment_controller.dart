import 'dart:developer';

import 'package:al_sultan_ecommerce/core/common/styles/app_snackbar.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../model/comment_model.dart';

class CommentController extends GetxController {
  var commentModel = Rxn<CommentModel>();
  var isLoading = false.obs;
  var sameBrand = false.obs;
  final commentController = TextEditingController();

  Future<void> postComment() async {
    final comment = commentController.text.trim();
    isLoading.value = true;
    if (comment.isEmpty) {
      AppSnackBar.showError(AppText.enterComment.tr);
    } else {
      // Include sameBrand.value in your logic (e.g., send to API)
      log('Comment: $comment, Same Brand: ${sameBrand.value}');
      // Add your post comment logic here
    }
    isLoading.value = false;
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
