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
      displayLarge: style(base.displayLarge, size: 34, weight: FontWeight.w700, height: 1.05, letterSpacing: -0.4),
      displayMedium: style(base.displayMedium, size: 30, weight: FontWeight.w700, height: 1.08, letterSpacing: -0.3),
      displaySmall: style(base.displaySmall, size: 27, weight: FontWeight.w700, height: 1.1, letterSpacing: -0.25),
      headlineLarge: style(base.headlineLarge, size: 25, weight: FontWeight.w700, height: 1.12, letterSpacing: -0.2),
      headlineMedium: style(base.headlineMedium, size: 22, weight: FontWeight.w600, height: 1.16, letterSpacing: -0.15),
      headlineSmall: style(base.headlineSmall, size: 20, weight: FontWeight.w600, height: 1.18, letterSpacing: -0.1),
      titleLarge: style(base.titleLarge, size: 18.5, weight: FontWeight.w600, height: 1.2, letterSpacing: -0.1),
      titleMedium: style(base.titleMedium, size: 16.2, weight: FontWeight.w600, height: 1.22),
      titleSmall: style(base.titleSmall, size: 14.2, weight: FontWeight.w600, height: 1.24),
      bodyLarge: style(base.bodyLarge, size: 15, weight: FontWeight.w400, height: 1.55),
      bodyMedium: style(base.bodyMedium, size: 13.8, weight: FontWeight.w400, height: 1.52),
      bodySmall: style(base.bodySmall, size: 12.6, weight: FontWeight.w500, height: 1.48),
      labelLarge: style(base.labelLarge, size: 13.2, weight: FontWeight.w600, height: 1.2, letterSpacing: 0.15),
      labelMedium: style(base.labelMedium, size: 12, weight: FontWeight.w600, height: 1.2, letterSpacing: 0.18),
      labelSmall: style(base.labelSmall, size: 11, weight: FontWeight.w600, height: 1.2, letterSpacing: 0.24),
    );
  }
}
