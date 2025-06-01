import 'dart:developer';

import 'package:get/get.dart';

import '../model/seller_details_model.dart';

class SellerDetailsController extends GetxController {
  var recentPostModel = Rxn<SellerDetailsModel>();
  // var singleRecentPostModel = Rxn<SingleRecentPostModel>();
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSellerData();
  }

  Future<void> fetchSellerData() async {
    isLoading.value = true;
    try {
      // Simulated demo data
      recentPostModel.value = SellerDetailsModel(
        success: true,
        statusCode: 200,
        message: "Success",
        data: [
          Data(
            id: "1",
            sellerName: "Jhon Deo",
            location: "89 Tree Lane, Suite 5, Boston",
            image:
                "https://images.unsplash.com/photo-1494790108377-be9c29b29330?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60",
            shopName: "Brand Value",
          ),
          Data(
            id: "2",
            sellerName: "Jhon Deo",
            location: "89 Tree Lane, Suite 5, Boston",
            image:
                "https://images.unsplash.com/photo-1517841905240-472988babdf9?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60",
            shopName: "Brand Value",
          ),
          Data(
            id: "3",
            sellerName: "Jhon Deo",
            location: "89 Tree Lane, Suite 5, Boston",
            image:
                "https://images.unsplash.com/photo-1534528741775-53994a69daeb?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60",
            shopName: "Good",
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

  // Future<void> fetchSingleRecentPostData() async {
  //   isLoading.value = true;
  //   try {
  //     // Simulated demo data
  //     singleRecentPostModel.value = SingleRecentPostModel(
  //       success: true,
  //       statusCode: 200,
  //       message: "Tool fetched successfully",
  //       data: Datum(
  //         id: "682dd91cd7b33eb03190063b",
  //         buyerName: "Md Rakib",
  //         productName: "Iphone",
  //         brand: "mobile",
  //         category: "mobile",
  //         address: "Dhaka",
  //         description: "nothing",
  //         isComment: true,
  //         comment: 150,
  //         image: [
  //           "https://images.unsplash.com/photo-1607936854279-55e8a4c64888?q=80&w=1364&auto=format&fit=crop",
  //           "https://images.unsplash.com/photo-1607936854279-55e8a4c64888?q=80&w=1364&auto=format&fit=crop",
  //           "https://images.unsplash.com/photo-1607936854279-55e8a4c64888?q=80&w=1364&auto=format&fit=crop",
  //         ],
  //       ),
  //     );
  //   } catch (e) {
  //     // Handle error if needed
  //     log("Error: $e");
  //   } finally {
  //     isLoading.value = false;
  //   }
}
