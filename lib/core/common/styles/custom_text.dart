import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/constants/app_colors.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final int? maxLines;
  final TextOverflow? textOverflow;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final bool? isOutfit;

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
    this.isOutfit,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: textAlign,
      text,
      style:
          isOutfit == true
              ? GoogleFonts.outfit(
                decoration: decoration,
                decorationColor: decorationColor ?? const Color(0xffA59F92),
                fontSize: fontSize ?? 16.sp,
                //letterSpacing: 1,
                color: color ?? AppColors.textPrimary,
                fontWeight: fontWeight ?? FontWeight.w600,
              )
              : GoogleFonts.inter(
                decoration: decoration,
                decorationColor: decorationColor ?? const Color(0xffA59F92),
                fontSize: fontSize ?? 16.sp,
                //letterSpacing: 1,
                color: color ?? AppColors.textPrimary,
                fontWeight: fontWeight ?? FontWeight.w600,
              ),
      overflow: textOverflow,
      maxLines: maxLines,
    );
  }
}
