import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../constants/app_colors.dart';

class AppTypography {
  static TextTheme textTheme(Brightness brightness) {
    final color = brightness == Brightness.dark ? AppColors.textDark : AppColors.textLight;
    final base = GoogleFonts.plusJakartaSansTextTheme();

    TextStyle style(
      TextStyle? source, {
      required double size,
      FontWeight weight = FontWeight.w400,
      double height = 1.2,
      double letterSpacing = 0,
    }) {
      return (source ?? const TextStyle()).copyWith(
        fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
        fontSize: size.sp,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );
    }

    return base.copyWith(
      displayLarge: style(base.displayLarge, size: 36, weight: FontWeight.w700, height: 1.08),
      displayMedium: style(base.displayMedium, size: 30, weight: FontWeight.w700, height: 1.08),
      displaySmall: style(base.displaySmall, size: 26, weight: FontWeight.w700, height: 1.1),
      headlineLarge: style(base.headlineLarge, size: 24, weight: FontWeight.w700, height: 1.12),
      headlineMedium: style(base.headlineMedium, size: 22, weight: FontWeight.w700, height: 1.12),
      headlineSmall: style(base.headlineSmall, size: 20, weight: FontWeight.w700, height: 1.15),
      titleLarge: style(base.titleLarge, size: 18, weight: FontWeight.w700, height: 1.18),
      titleMedium: style(base.titleMedium, size: 16, weight: FontWeight.w600, height: 1.2),
      titleSmall: style(base.titleSmall, size: 14, weight: FontWeight.w600, height: 1.25),
      bodyLarge: style(base.bodyLarge, size: 15, weight: FontWeight.w500, height: 1.5),
      bodyMedium: style(base.bodyMedium, size: 13.5, weight: FontWeight.w500, height: 1.45),
      bodySmall: style(base.bodySmall, size: 12.5, weight: FontWeight.w500, height: 1.4),
      labelLarge: style(base.labelLarge, size: 13, weight: FontWeight.w700, height: 1.2),
      labelMedium: style(base.labelMedium, size: 12, weight: FontWeight.w600, height: 1.2),
      labelSmall: style(base.labelSmall, size: 11, weight: FontWeight.w600, height: 1.2),
    );
  }
}
