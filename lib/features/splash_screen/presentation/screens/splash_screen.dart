import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_sizes.dart';
import '../../../../core/utils/constants/logo_path.dart';
import '../../controllers/splash_controller.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});
  final controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(),
            SizedBox(height:  getHeight(70)),
            Image.asset(LogoPath.appLogo, height: 54, width: 254,),
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 70.0),
              child: SpinKitCircle(size: 60, color: AppColors.textWhite),
            ),
          ],
        ),
      ),
    );
  }
}
