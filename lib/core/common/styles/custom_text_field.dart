import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/constants/app_colors.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.suffix,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.readOnly = false,
    this.prefixIcon,
    this.fillColor,
    this.maxLine = 1,
    this.radius = 8,
    this.hintStyle,
    this.style,
    this.showEnabledBorder = true,
    this.showFocusedBorder = true,
    this.isPasswordField = false,
    this.togglePasswordVisibility,
    this.isPasswordVisible,
    this.onChanged,
    this.borderColor,
    this.onChange,
    this.minLine,
  });

  final TextEditingController controller;
  final Color? borderColor;
  final Function(String)? onChange;
  final String hintText;
  final bool obscureText;
  final dynamic fillColor;
  final Widget? suffix;
  final int? minLine;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final bool readOnly;
  final int? maxLine;
  final double radius;
  final TextStyle? hintStyle;
  final TextStyle? style;
  final bool showEnabledBorder;
  final bool showFocusedBorder;
  final bool isPasswordField;
  final VoidCallback? togglePasswordVisibility;
  final bool? isPasswordVisible;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      maxLines: maxLine,
      minLines: minLine,
      readOnly: readOnly,
      keyboardType: keyboardType,
      obscureText: obscureText,
      controller: controller,
      style:
          style ??
          GoogleFonts.outfit(
            color: AppColors.black,
            fontSize: 16.sp,
            height: 20.h / 14.h,
          ),
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIcon,
        suffixIcon:
            isPasswordField
                ? IconButton(
                  icon: Icon(
                    isPasswordVisible ?? false
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: const Color.fromRGBO(99, 111, 133, 1),
                  ),
                  onPressed: togglePasswordVisibility,
                )
                : suffix,
        hintStyle:
            hintStyle ??
            GoogleFonts.outfit(
              color: Color(0xFF808080),
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              height: 20.h / 14.h,
            ),
        fillColor: fillColor ?? Colors.white,
        filled: true,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: borderColor ?? Color(0xFFEFEFEF),
            width: 1.w,
          ),
          borderRadius: BorderRadius.circular(radius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: borderColor ?? Color(0xFFDADADA),
            width: 1.w,
          ),
          borderRadius: BorderRadius.circular(radius),
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
        errorStyle: GoogleFonts.outfit(
          color: Colors.redAccent,
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      validator: validator,
    );
  }
}
