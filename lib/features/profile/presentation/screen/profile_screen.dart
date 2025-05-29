import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/image_path.dart';
import 'package:al_sultan_ecommerce/features/profile/presentation/widgets/profile_header.dart';
import 'package:al_sultan_ecommerce/features/profile/presentation/widgets/profile_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  final bool needSubcription;
  const ProfileScreen({super.key, required this.needSubcription});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              Center(
                child: CustomText(
                  text: AppText.profile.tr,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 35.h),
              ProfileHeader(name: 'Esther Howard', image: ImagePath.profile),
              SizedBox(height: 28.h),
              ProfileList(needSubcription: needSubcription),
            ],
          ),
        ),
      ),
    );
  }
}
