import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/features/profile/presentation/widgets/logout_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/utils/constants/icon_path.dart';
import '../../../../routes/app_routes.dart';
import 'delete_bottom_sheet.dart';
import 'profile_list_widget.dart';

class ProfileList extends StatelessWidget {
  final bool needSubcription;
  const ProfileList({super.key, required this.needSubcription});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProfileListWidget(
          icon: IconPath.language,
          title: AppText.language.tr,
          onTap: () {
            Get.toNamed(AppRoute.profileLanguageScreen);
          },
        ),
        SizedBox(height: 8.h),
        ProfileListWidget(
          icon: IconPath.key,
          title: AppText.passwordManager.tr,
          onTap: () {
            Get.toNamed(AppRoute.changePasswordScreen);
          },
        ),
        if (needSubcription == true) ...[
          SizedBox(height: 8.h),
          ProfileListWidget(
            icon: IconPath.crown,
            title: AppText.subcription.tr,
            onTap: () {
              Get.toNamed(AppRoute.subscriptionScreen);
            },
          ),
        ],
        SizedBox(height: 8.h),
        ProfileListWidget(
          icon: IconPath.info,
          title: AppText.help.tr,
          onTap: () {
            Get.toNamed(AppRoute.helpScreen);
          },
        ),
        SizedBox(height: 8.h),
        ProfileListWidget(
          icon: IconPath.lock,
          title: AppText.policy.tr,
          onTap: () {
            Get.toNamed(AppRoute.policyScreen);
          },
        ),
        SizedBox(height: 8.h),
        ProfileListWidget(
          icon: IconPath.card,
          title: AppText.delete.tr,
          onTap: () {
            DeleteBottomSheet.showDeleteBottomSheet(context);
          },
        ),
        SizedBox(height: 8.h),
        ProfileListWidget(
          iconColor: AppColors.theme,
          textColor: AppColors.theme,
          icon: IconPath.logout,
          title: AppText.logOut.tr,
          onTap: () {
            LogoutBottomSheet.showLogoutBottomSheet(context);
          },
        ),
      ],
    );
  }
}
