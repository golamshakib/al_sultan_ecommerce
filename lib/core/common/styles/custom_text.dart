import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/constants/app_colors.dart';
import '../../../features/language/controller/language_controller.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final int? maxLines;
  final TextOverflow? textOverflow;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final TextAlign? textAlign;

  const CustomText({
    super.key,
    required this.text,
    this.maxLines,
    this.textOverflow,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.decoration,
    this.decorationColor,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    final languageController = Get.find<LanguageController>(tag: null);
    final isArabic = languageController.language.value == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Text(
        text,
        textAlign: textAlign,
        style: GoogleFonts.poppins(
          decoration: decoration,
          decorationColor: decorationColor ?? AppColors.primary,
          fontSize: fontSize ?? 16.sp,
          color: color ?? AppColors.primary,
          fontWeight: fontWeight ?? FontWeight.w600,
        ),
        overflow: textOverflow,
        maxLines: maxLines,
      ),
    );
  }
}
