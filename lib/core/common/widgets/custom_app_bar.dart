import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/icon_path.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../styles/custom_text.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool isIcon;
  final String? image;
  final bool showBackArrow;
  final String? image1;
  final bool isImage;
  final bool isPage;
  final bool isNav;
  final String? page;
  final Widget? namePage;
  final VoidCallback? onTap;
  final bool isCreate;

  const CustomAppBar({
    super.key,
    required this.title,
    this.isIcon = false,
    this.image,
    this.showBackArrow = true,
    this.image1,
    this.isPage = false,
    this.page,
    this.isImage = false,
    this.onTap,
    this.isNav = false,
    this.namePage,
    this.isCreate = false,
  });

  @override
  Size get preferredSize => Size.fromHeight(56.h);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white, // Match AppBar background color
      child: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading:
            showBackArrow
                ? Padding(
                  padding: EdgeInsets.only(left: 16.w, top: 12.h),
                  child: GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Image.asset(
                      IconPath.back,
                      width: 44.w,
                      height: 44.h,
                      fit: BoxFit.fill,
                    ),
                  ),
                )
                : null,
        title: Padding(
          padding: EdgeInsets.only(top: 8.h),
          child: Row(
            children: [
              if (isImage) ...[
                Image.asset(image1!, width: 40.w, height: 40.h),
                SizedBox(width: 8.w),
              ],
              CustomText(
                text: title,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
        ),
        centerTitle: false,
        actions:
            isIcon && image != null
                ? [
                  Padding(
                    padding: EdgeInsets.only(right: 24.w),
                    child: GestureDetector(
                      onTap: onTap,
                      child: Image.asset(image!, width: 24.w, height: 24.h),
                    ),
                  ),
                ]
                : null,
      ),
    );
  }
}
