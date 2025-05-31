import 'package:get/get.dart';

import '../features/authentication/presentation/screens/forget_password_screen.dart';
import '../features/authentication/presentation/screens/location_screen.dart';
import '../features/authentication/presentation/screens/login_screen.dart';
import '../features/authentication/presentation/screens/reset_password_screen.dart';
import '../features/authentication/presentation/screens/sing_up_screen.dart';
import '../features/nav_bar/presentation/screens/buyer_nav_bar.dart';
import '../features/nav_bar/presentation/screens/seller_nav_bar.dart';
import '../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../features/onboarding/presentation/screens/onboarding_two_screen.dart';
import '../features/profile/presentation/screen/change_password_screen.dart';
import '../features/profile/presentation/screen/help_screen.dart';
import '../features/profile/presentation/screen/policy_screen.dart';
import '../features/profile/presentation/screen/profile_language_screen.dart';
import '../features/profile/presentation/screen/subscription_screen.dart';
import '../features/splash_screen/presentation/screens/splash_screen.dart';

class AppRoute {
  static String init = "/SplashScreen";
  static String loginScreen = "/loginScreen";
  static String signUpScreen = "/signUpScreen";
  static String onboardingScreen = "/onboardingScreen";
  static String onboardingTwoScreen = "/onboardingTwoScreen";
  static String locationScreen = "/locationScreen";
  static String forgetPasswordScreen = "/forgetPasswordScreen";
  static String resetPasswordScreen = "/resetPasswordScreen";
  static String buyerNavBar = "/buyerNavBar";
  static String sellerNavBar = "/sellerNavBar";
  static String profileLanguageScreen = "/profileLanguageScreen";
  static String changePasswordScreen = "/changePasswordScreen";
  static String helpScreen = "/helpScreen";
  static String policyScreen = "/policyScreen";
  static String subscriptionScreen = "/subscriptionScreen";

  static List<GetPage> routes = [
    GetPage(name: init, page: () => SplashScreen()),
    GetPage(name: loginScreen, page: () => LoginScreen()),
    GetPage(name: signUpScreen, page: () => SignUpScreen()),
    GetPage(name: onboardingScreen, page: () => OnboardingScreen()),
    GetPage(name: onboardingTwoScreen, page: () => OnboardingTwoScreen()),
    GetPage(name: locationScreen, page: () => LocationScreen()),
    GetPage(name: forgetPasswordScreen, page: () => ForgetPasswordScreen()),
    GetPage(name: resetPasswordScreen, page: () => ResetPasswordScreen()),
    GetPage(name: buyerNavBar, page: () => BuyerNavBar()),
    GetPage(name: sellerNavBar, page: () => SellerNavBar()),
    GetPage(name: profileLanguageScreen, page: () => ProfileLanguageScreen()),
    GetPage(name: changePasswordScreen, page: () => ChangePasswordScreen()),
    GetPage(name: helpScreen, page: () => HelpScreen()),
    GetPage(name: policyScreen, page: () => PolicyScreen()),
    GetPage(name: subscriptionScreen, page: () => SubscriptionScreen()),
  ];
}
