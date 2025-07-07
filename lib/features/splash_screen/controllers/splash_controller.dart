import 'dart:developer';

import 'package:al_sultan_ecommerce/features/language/presentation/screen/language_screen.dart';
import 'package:al_sultan_ecommerce/features/nav_bar/presentation/screens/buyer_nav_bar.dart';
import 'package:al_sultan_ecommerce/features/nav_bar/presentation/screens/seller_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/services/Auth_service.dart';
import '../../../core/utils/constants/enums.dart';

class SplashController extends GetxController {
  static const _splashDelay = Duration(seconds: 2);
  static const _transitionDuration = Duration(milliseconds: 400);
  static const _transitionCurve = Curves.easeOut;

  @override
  void onInit() {
    super.onInit();
    _initAndNavigate();
  }

  Future<void> _initAndNavigate() async {
    try {
      // Wait for splash delay and AuthService initialization
      await Future.wait([Future.delayed(_splashDelay), AuthService.init()]);

      // Check authentication status
      if (AuthService.token != null) {
        // Get user role
        final roleString = await AuthService.getRole();
        log("Role is: $roleString");
        log("Token is: ${AuthService.token}");

        // Convert string role to Role enum
        Role? role;
        if (roleString != null) {
          try {
            role = Role.values.firstWhere(
              (e) => e.toString().split('.').last == roleString.toUpperCase(),
            );
          } catch (e) {
            log("Error converting role: $e");
          }
        }

        if (role == null) {
          await _logoutAndGoToOnboarding();
          return;
        }

        // Navigate based on role
        switch (role) {
          case Role.SELLER:
            _goToSeller();
            break;
          case Role.BUYER:
            _goToBuyer();
            break;
        }
      } else {
        await _logoutAndGoToOnboarding();
      }
    } catch (e) {
      log("Initialization error: $e");
      await _logoutAndGoToOnboarding();
      Get.snackbar(
        'Error',
        'Failed to initialize. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    }
  }

  Future<void> _logoutAndGoToOnboarding() async {
    // Only attempt logout if token exists
    if (AuthService.token != null) {
      try {
        await AuthService.logoutUser();
      } catch (e) {
        debugPrint('Logout error: $e');
      }
    }
    _goToOnboarding();
  }

  void _goToOnboarding() {
    Get.offAll(
      () => LanguageScreen(),
      transition: Transition.rightToLeftWithFade,
      duration: _transitionDuration,
      curve: _transitionCurve,
    );
  }

  void _goToBuyer() {
    Get.offAll(
      () => BuyerNavBar(),
      transition: Transition.rightToLeftWithFade,
      duration: _transitionDuration,
      curve: _transitionCurve,
    );
  }

  void _goToSeller() {
    Get.offAll(
      () => SellerNavBar(),
      transition: Transition.rightToLeftWithFade,
      duration: _transitionDuration,
      curve: _transitionCurve,
    );
  }
}
