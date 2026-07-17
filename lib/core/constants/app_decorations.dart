import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_gradients.dart';
import 'app_radius.dart';
import 'app_shadows.dart';

class AppDecorations {
  static BoxDecoration card({required bool isDark}) {
    return BoxDecoration(
      gradient: isDark ? AppGradients.executiveSurface : AppGradients.banner,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      border: Border.all(
        color: isDark ? AppColors.borderDark.withValues(alpha: 0.9) : AppColors.borderLight,
      ),
      boxShadow: AppShadows.card(isDark: isDark),
    );
  }

  static BoxDecoration glass({required bool isDark}) {
    return BoxDecoration(
      color: (isDark ? AppColors.cardDark : AppColors.white).withValues(alpha: isDark ? 0.78 : 0.9),
      borderRadius: BorderRadius.circular(AppRadius.lg),
      border: Border.all(
        color: isDark ? AppColors.white.withValues(alpha: 0.08) : AppColors.borderLight.withValues(alpha: 0.8),
      ),
      boxShadow: AppShadows.glass(isDark: isDark),
    );
  }

  static BoxDecoration section({required bool isDark}) {
    return BoxDecoration(
      color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
      borderRadius: BorderRadius.circular(AppRadius.xl),
      border: Border.all(
        color: isDark ? AppColors.borderDark.withValues(alpha: 0.85) : AppColors.borderLight,
      ),
    );
  }

  static BoxDecoration gradientCard({
    required Gradient gradient,
    required bool isDark,
  }) {
    return BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      boxShadow: AppShadows.floating(isDark: isDark),
    );
  }

  static BoxDecoration hero({required bool isDark}) {
    return BoxDecoration(
      gradient: AppGradients.hero,
      borderRadius: BorderRadius.circular(AppRadius.xl),
      border: Border.all(
        color: isDark ? AppColors.white.withValues(alpha: 0.08) : AppColors.borderLight,
      ),
      boxShadow: AppShadows.floating(isDark: isDark),
    );
  }

  static BoxDecoration outlined({required bool isDark}) {
    return BoxDecoration(
      color: isDark ? AppColors.surfaceDark : AppColors.white,
      borderRadius: BorderRadius.circular(AppRadius.md),
      border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
    );
  }
}
