import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppShadows {
  static List<BoxShadow> small({required bool isDark}) {
    return [
      BoxShadow(
        color: isDark ? AppColors.shadowDark.withValues(alpha: 0.34) : AppColors.shadowLight.withValues(alpha: 0.18),
        blurRadius: 14,
        offset: const Offset(0, 6),
      ),
    ];
  }

  static List<BoxShadow> medium({required bool isDark}) {
    return [
      BoxShadow(
        color: isDark ? AppColors.shadowDark.withValues(alpha: 0.44) : AppColors.shadowLight.withValues(alpha: 0.2),
        blurRadius: 26,
        offset: const Offset(0, 12),
      ),
    ];
  }

  static List<BoxShadow> large({required bool isDark}) {
    return [
      BoxShadow(
        color: isDark ? AppColors.shadowDark.withValues(alpha: 0.52) : AppColors.shadowLight.withValues(alpha: 0.24),
        blurRadius: 34,
        offset: const Offset(0, 16),
      ),
    ];
  }

  static List<BoxShadow> floating({required bool isDark}) {
    return [
      BoxShadow(
        color: isDark ? AppColors.shadowDark.withValues(alpha: 0.56) : AppColors.shadowLight.withValues(alpha: 0.26),
        blurRadius: 40,
        offset: const Offset(0, 20),
      ),
      BoxShadow(
        color: AppColors.primary.withValues(alpha: isDark ? 0.08 : 0.05),
        blurRadius: 24,
        offset: const Offset(0, 8),
      ),
    ];
  }

  static List<BoxShadow> glass({required bool isDark}) {
    return [
      BoxShadow(
        color: isDark ? AppColors.shadowDark.withValues(alpha: 0.46) : AppColors.shadowLight.withValues(alpha: 0.16),
        blurRadius: 28,
        offset: const Offset(0, 12),
      ),
    ];
  }

  static List<BoxShadow> card({required bool isDark}) => medium(isDark: isDark);

  static List<BoxShadow> soft({required bool isDark}) => card(isDark: isDark);

  static List<BoxShadow> primaryGlow({required bool isDark}) {
    return [
      BoxShadow(
        color: AppColors.primary.withValues(alpha: isDark ? 0.2 : 0.12),
        blurRadius: 30,
        spreadRadius: -2,
        offset: const Offset(0, 10),
      ),
    ];
  }
}
