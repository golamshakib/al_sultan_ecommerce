import 'package:get/get.dart';
import '../../chat/presentation/screen/chat_screen.dart';
import '../../home/presentation/screen/seller_home_screen.dart';
import '../../profile/presentation/screen/profile_screen.dart';

class SellerNavBarController extends GetxController {
  int selectedIndex = 0;
  int get currentIndex => selectedIndex;

  List screens = [
    SellerHomeScreen(),
    SellerHomeScreen(),
    SellerHomeScreen(),
    ChatScreen(),
    ProfileScreen(needSubcription: true),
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
