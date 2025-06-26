import 'package:get/get.dart';

import '../../features/buyer_post/controller/seller_review_controller.dart';
import '../../features/chat/controller/chat_screen_controller.dart';
import '../../features/chat/controller/message_controller.dart';
import '../../features/splash_screen/controllers/splash_controller.dart';

class ControllerBinder extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController(), fenix: true);
    Get.lazyPut<MessageController>(() => MessageController(), fenix: true);
    Get.lazyPut<SellerReviewController>(
      () => SellerReviewController(),
      fenix: true,
    );
    Get.lazyPut<ChatScreenController>(
      () => ChatScreenController(),
      fenix: true,
    );
  }
}
