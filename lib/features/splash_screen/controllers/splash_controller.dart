import 'package:al_sultan_ecommerce/features/language/presentation/screen/language_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/services/Auth_service.dart';
import '../../../core/utils/constants/enums.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _initAndNavigate();
  }

  Future<void> _initAndNavigate() async {
    // Wait for both splash delay and AuthService initialization
    await Future.wait([
      Future.delayed(const Duration(seconds: 2)), // Splash delay
      AuthService.init(), // Ensure AuthService is initialized
    ]);

    if (!AuthService.hasToken()) {
      _goToOnboarding();
      return;
    }

    // Get the role directly from SharedPreferences since we can't modify AuthService
    final role = await _getUserRoleFromPrefs();

    // ignore: unrelated_type_equality_checks
    if (role == Role.BUYER) {
      _goToHelper();
      // ignore: unrelated_type_equality_checks
    } else if (role == Role.SELLER) {
      _goToNeeder();
    } else {
      _goToOnboarding();
    }
  }

  Future<String?> _getUserRoleFromPrefs() async {
    try {
      // Access SharedPreferences directly since we can't modify AuthService
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString('user_role');
    } catch (e) {
      Get.snackbar('Error', 'Failed to get user role');
      return null;
    }
  }

  void _goToOnboarding() {
    Get.offAll(
      () => LanguageScreen(),
      transition: Transition.rightToLeftWithFade,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
    );
  }

  void _goToHelper() {
    // Get.offAll(() => HelperNavBar());
  }

  void _goToNeeder() {
    // Get.offAll(() => NeederNavBar());
  }
}
