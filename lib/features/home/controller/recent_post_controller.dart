import 'dart:developer';

import 'package:get/get.dart';
import '../model/recent_post_model.dart';
import '../model/single_recent_post_model.dart';

class RecentPostController extends GetxController {
  var recentPostModel = Rxn<RecentPostModel>();
  var singleRecentPostModel = Rxn<SingleRecentPostModel>();
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchRecentPostData();
  }

  Future<void> fetchRecentPostData() async {
    isLoading.value = true;
    try {
      // Simulated demo data
      recentPostModel.value = RecentPostModel(
        success: true,
        statusCode: 200,
        message: "Success",
        data: [
          Data(
            id: "1",
            productName: "iPhone 12 Pro",
            location: "89 Tree Lane, Suite 5, Boston",
            image:
                "https://images.unsplash.com/photo-1607936854279-55e8a4c64888?q=80&w=1364&auto=format&fit=crop",
            brand: "Apple",
          ),
          Data(
            id: "2",
            productName: "iPhone 12 Pro",
            location: "89 Tree Lane, Suite 5, Boston",
            image:
                "https://images.unsplash.com/photo-1607936854279-55e8a4c64888?q=80&w=1364&auto=format&fit=crop",
            brand: "Apple",
          ),
          Data(
            id: "3",
            productName: "iPhone 12 Pro",
            location: "89 Tree Lane, Suite 5, Boston",
            image:
                "https://images.unsplash.com/photo-1607936854279-55e8a4c64888?q=80&w=1364&auto=format&fit=crop",
            brand: "Apple",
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

  Future<void> fetchSingleRecentPostData() async {
    isLoading.value = true;
    try {
      // Simulated demo data
      singleRecentPostModel.value = SingleRecentPostModel(
        success: true,
        statusCode: 200,
        message: "Tool fetched successfully",
        data: Datum(
          id: "682dd91cd7b33eb03190063b",
          buyerName: "Md Rakib",
          productName: "Iphone",
          brand: "mobile",
          category: "mobile",
          address: "Dhaka",
          description: "nothing",
          isComment: false,
          comment: 150,
          image: [
            "https://images.unsplash.com/photo-1607936854279-55e8a4c64888?q=80&w=1364&auto=format&fit=crop",
            "https://images.unsplash.com/photo-1607936854279-55e8a4c64888?q=80&w=1364&auto=format&fit=crop",
            "https://images.unsplash.com/photo-1607936854279-55e8a4c64888?q=80&w=1364&auto=format&fit=crop",
          ],
        ),
      );
    } catch (e) {
      // Handle error if needed
      log("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
