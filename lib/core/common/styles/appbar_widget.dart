import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/constants/app_colors.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool isTitle;
  final bool isAction;
  final bool isAction2;
  final IconData? actionIcon;
  final IconData? actionIcon2;
  final VoidCallback? onPressed;
  final VoidCallback? onPressed2;
  final Color? borderColor;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? borderColor2;
  final Color? iconColor2;

  const AppBarWidget({
    super.key,
    this.title,
    this.isTitle = false,
    this.isAction = false,
    this.isAction2 = false,
    this.actionIcon,
    this.actionIcon2,
    this.onPressed,
    this.onPressed2,
    this.borderColor,
    this.iconColor,
    this.backgroundColor,
    this.borderColor2,
    this.iconColor2,
  });

  /// **Fix: Implement `preferredSize`**
  @override
  Size get preferredSize => Size.fromHeight(56.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: backgroundColor ?? Colors.white,
      surfaceTintColor: backgroundColor ?? Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: Padding(
        padding: EdgeInsets.only(left: 16.w),
        child: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            height: 40.h,
            width: 40.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.black.withAlpha(25),
              ),
            ),
            child: Center(
              child: Icon(
                Icons.arrow_back,
                size: 20,
                color: Color(0xff0C1415),
              ),
            ),
          ),
        ),
      ),
      title: isTitle && title != null
          ? Text(
              title!,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            )
          : null,
      actions: [
        if (isAction)
          _buildActionButton(actionIcon, onPressed, borderColor, iconColor),
        if (isAction2)
          _buildActionButton(actionIcon2, onPressed2, borderColor2, iconColor2),
        SizedBox(width: 16.w),
      ],
    );
  }

  Widget _buildActionButton(IconData? icon, VoidCallback? onPressed,
      Color? border, Color? iconColor) {
    return Container(
      height: 45,
      width: 45,
      margin: EdgeInsets.only(right: 8.w),
      decoration: BoxDecoration(
        border: Border.all(color: border ?? Colors.transparent),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: IconButton(
          icon: Icon(icon ?? Icons.arrow_back_ios,
              color: iconColor ?? Colors.black),
          onPressed: onPressed,
        ),
      ),
    );
  }
}
