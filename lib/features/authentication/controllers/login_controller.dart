import 'dart:convert';
import 'dart:developer';

import 'package:al_sultan_ecommerce/features/authentication/presentation/screens/location_screen.dart';
import 'package:al_sultan_ecommerce/features/authentication/presentation/screens/otp_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/common/styles/app_snackbar.dart';
import '../../../core/services/Auth_service.dart';
// import '../../../core/services/network_caller.dart';
import '../../../core/services/push_notification_service.dart';
import '../../../core/utils/constants/app_texts.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/constants/enums.dart';
import '../../../core/utils/logging/logger.dart' show AppLoggerHelper;
import '../../../routes/app_routes.dart';
import 'package:http/http.dart' as http;

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  var isRemember = false.obs;
  RxBool isLoading = false.obs;
  var isPasswordVisible = true.obs;
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  @override
  void onInit() {
    super.onInit();
    loadSavedCredentials();
  }

  static Future<void> loadSavedCredentials() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? rememberMe = prefs.getBool('rememberMe');

    if (rememberMe == true) {
      // Only autofill if "Remember Me" is enabled
      String? email = prefs.getString('email');
      String? password = prefs.getString('password');
      if (email != null && password != null) {
        final LoginController loginController = Get.find<LoginController>();
        loginController.emailController.text = email;
        loginController.passwordController.text = password;
        loginController.isRemember.value = true;
      }
    } else {
      // If "Remember Me" is not enabled, ensure the fields are empty
      final LoginController loginController = Get.find<LoginController>();
      loginController.emailController.clear();
      loginController.passwordController.clear();
    }
  }

  void login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (email.isEmpty || password.isEmpty) {
      AppSnackBar.showError(AppText.pleaseEnterEmailAndPassword.tr);
      return;
    }

    if (!emailRegex.hasMatch(email)) {
      AppSnackBar.showError(AppText.invalidEmailAddress.tr);
      return;
    }

    isLoading(true);
    final Map<String, dynamic> requestBody = {
      'email': email,
      "password": password,
      "fcmToken": PushNotificationService.fcmToken,
    };

    try {
      final response = await http.post(
        Uri.parse(AppUrls.login),
        body: jsonEncode(requestBody),
        headers: {'Content-Type': 'application/json'},
      );

      final responseData = jsonDecode(response.body) as Map<String, dynamic>;

      log("message is:$requestBody");
      log('Status Code: ${response.statusCode}');
      if (response.statusCode == 400) {
        AppSnackBar.showError(AppText.passwordNotMatch.tr);
      } else if (response.statusCode == 404) {
        AppSnackBar.showError(AppText.userNotExist.tr);
      } else if (response.statusCode == 403) {
        AppSnackBar.showError(AppText.userBlocked.tr);
      } else if (response.statusCode == 308) {
        String type = responseData['data']['type'];
        String roleString = responseData['data']['role'];
        String userID = responseData['data']['userId'] ?? "";
        Role role =
            roleString.toUpperCase() == 'SELLER' ? Role.SELLER : Role.BUYER;
        AppSnackBar.showSuccess(AppText.confirmEmailVerification.tr);
        Get.offAll(
          () => OtpScreen(userId: userID, type: type),
          arguments: role,
        );
      } else if (response.statusCode == 307) {
        String accesstoken = responseData['data']['accessToken'];
        String roleString = responseData['data']['role'];
        Role role =
            roleString.toUpperCase() == 'SELLER' ? Role.SELLER : Role.BUYER;
        AppSnackBar.showSuccess(AppText.updateStoreLocation.tr);
        Get.offAll(
          () => LocationScreen(accesstoken: accesstoken),
          arguments: role,
        );
      } else if (response.statusCode == 200) {
        String? token = responseData['data']['accessToken'];
        String role = responseData['data']['role'];
        String userID = responseData['data']['id'] ?? "";
        if (token != null) {
          await AuthService.saveToken(token, role);
          await AuthService.saveUID(userID);
          log("Token is saved: $token");
          log("UID is: $userID");
          log("role is: $role");

          final savedToken = await AuthService.getToken();
          if (savedToken != null && savedToken.isNotEmpty) {
            // Convert the string role to uppercase for comparison with enum
            if (role.toUpperCase() == Role.BUYER.toString().split('.').last) {
              Get.offAllNamed(AppRoute.buyerNavBar);
            } else if (role.toUpperCase() ==
                Role.SELLER.toString().split('.').last) {
              Get.offAllNamed(AppRoute.sellerNavBar);
            } else {
              AppSnackBar.showError(AppText.invalidUserType.tr);
            }
          }
        }
      }
    } catch (e, stack) {
      AppLoggerHelper.error('Error: $e stack: $stack');
      AppSnackBar.showError(AppText.errorDuringLogin.tr);
    } finally {
      isLoading.value = false;
    }
  }
}
