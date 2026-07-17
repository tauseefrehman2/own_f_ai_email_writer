import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppShadows {
  static List<BoxShadow> small({required bool isDark}) {
    return [
      BoxShadow(
        color: isDark ? AppColors.shadowDark : AppColors.shadowLight,
        blurRadius: isDark ? 10 : 8,
        offset: const Offset(0, 4),
      ),
    ];
  }

  static List<BoxShadow> medium({required bool isDark}) {
    return [
      BoxShadow(
        color: isDark ? AppColors.shadowDark : AppColors.shadowLight,
        blurRadius: isDark ? 18 : 16,
        offset: const Offset(0, 8),
      ),
    ];
  }

  static List<BoxShadow> large({required bool isDark}) {
    return [
      BoxShadow(
        color: isDark ? AppColors.shadowDark : AppColors.shadowLight,
        blurRadius: isDark ? 28 : 24,
        offset: const Offset(0, 12),
      ),
    ];
  }

  static List<BoxShadow> floating({required bool isDark}) {
    return [
      BoxShadow(
        color: isDark ? AppColors.shadowDark : AppColors.shadowLight,
        blurRadius: isDark ? 34 : 28,
        offset: const Offset(0, 16),
      ),
    ];
  }

  static List<BoxShadow> glass({required bool isDark}) {
    return [
      BoxShadow(
        color: isDark ? AppColors.shadowDark.withOpacity(0.4) : AppColors.shadowLight.withOpacity(0.18),
        blurRadius: 22,
        offset: const Offset(0, 10),
      ),
    ];
  }

  static List<BoxShadow> card({required bool isDark}) => medium(isDark: isDark);

  static List<BoxShadow> soft({required bool isDark}) => card(isDark: isDark);
}
