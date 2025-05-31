import 'dart:developer';

import 'package:get/get.dart';
import '../model/recent_post_model.dart';

class RecentPostController extends GetxController {
  var recentPostModel = Rxn<RecentPostModel>();
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchRecentPostData(); // Fetch data when the controller is initialized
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
}
