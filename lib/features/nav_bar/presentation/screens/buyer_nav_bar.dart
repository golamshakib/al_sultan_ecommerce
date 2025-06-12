import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/icon_path.dart';
import '../../controllers/buyer_nav_bar_controller.dart';

class BuyerNavBar extends StatelessWidget {
  BuyerNavBar({super.key});

  final controller = Get.put(BuyerNavBarController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BuyerNavBarController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(child: controller.screens[controller.currentIndex]),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(25),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            height: 80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buildNavItem(
                  isColor: true,
                  icon: IconPath.home,
                  isText: true,
                  label: AppText.homeNav.tr,
                  index: 0,
                  controller: controller,
                ),
                buildNavItem(
                  isColor: true,
                  icon: IconPath.prorduct,
                  isText: true,
                  label: AppText.posts.tr,
                  index: 1,
                  controller: controller,
                ),
                buildNavItem(
                  isColor: false,
                  icon: IconPath.add,
                  index: 2,
                  controller: controller,
                  label: "",
                  isText: false,
                  width: 40.w,
                  height: 40.h,
                ),
                buildNavItem(
                  isColor: true,
                  icon: IconPath.chat,
                  isText: true,
                  label: AppText.chat.tr,
                  index: 3,
                  controller: controller,
                ),
                buildNavItem(
                  isColor: true,
                  icon: IconPath.profile,
                  isText: true,
                  label: AppText.profile.tr,
                  index: 4,
                  controller: controller,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildNavItem({
    required bool isText,
    required bool isColor,
    required String icon,
    required String label,
    required int index,
    required BuyerNavBarController controller,
    double? height,
    double? width,
  }) {
    final isSelected = controller.currentIndex == index;
    final screenIndex = index > 4 ? index - 1 : index;

    return InkWell(
      onTap: () => controller.changeIndex(screenIndex),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            icon,
            color:
                isColor
                    ? (isSelected ? AppColors.primary : AppColors.light)
                    : null,
            width: width ?? 24.w,
            height: height ?? 24.h,
            fit: BoxFit.fill,
          ),
          if (isText == true) ...[
            SizedBox(height: 4.h),
            CustomText(
              text: label,
              color: isSelected ? AppColors.primary : AppColors.light,
              fontSize: 12.sp,
              fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
            ),
          ],
        ],
      ),
    );
  }
}
