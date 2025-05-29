import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/constants/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onPressed,
    this.buttonColor = AppColors.primary,
    this.buttonTextColor = Colors.white,
    required this.title,
    this.borderColor,
    this.isIcon = true,
    this.iconColor = AppColors.white,
    this.radius = 8.0,
    this.height = 50,
  });

  final VoidCallback onPressed;
  final dynamic buttonColor, borderColor, iconColor;
  final Color buttonTextColor;
  final double radius, height;
  final String title;
  final bool isIcon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          gradient: buttonColor is Gradient ? buttonColor : null,
          // Use gradient if provided
          color: buttonColor is Color ? buttonColor : AppColors.primary,
          // Default color if no gradient is passed
          borderRadius: BorderRadius.circular(radius),
          // border: Border.all(width: 1, color: borderColor ?? AppColors.primary),
        ),
        child: Center(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  color: buttonTextColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                  height: 22 / 16,
                  letterSpacing: -0.6,
                ),
              ),
              if (isIcon == false) ...[
                SizedBox(width: 12.w),
                Icon(Icons.arrow_forward, size: 20, color: iconColor),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
