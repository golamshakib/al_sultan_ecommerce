import 'package:get/get.dart';

import '../../buyer_post/presentation/screen/buyer_post_screen.dart';
import '../../buyer_post_create/presentation/screen/create_post_screen.dart';
import '../../chat/presentation/screen/chat_screen.dart';
import '../../home/presentation/screen/buyer_home_screen.dart';
import '../../profile/presentation/screen/profile_screen.dart';

class BuyerNavBarController extends GetxController {
  int selectedIndex = 0;
  int get currentIndex => selectedIndex;

  List screens = [
    BuyerHomeScreen(),
    BuyerPostScreen(),
    CreatePostScreen(),
    ChatScreen(isBuyer: true,),
    ProfileScreen(needSubcription: false),
    // FavouriteScreen(),
    // ProductScreen(),
    // ChatScreen(),
    // ProfileScreen(),
  ];

  void changeIndex(int index) {
    if (selectedIndex == index) {
      return;
    }
    selectedIndex = index;
    update();
  }

  void backToHome() {
    changeIndex(0);
  }

  void backToChat() {
    changeIndex(3);
  }
}
