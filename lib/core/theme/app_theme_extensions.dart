import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_gradients.dart';
import '../constants/app_shadows.dart';

@immutable
class AppThemeTokens extends ThemeExtension<AppThemeTokens> {
  const AppThemeTokens({
    required this.cardShadows,
    required this.glassShadows,
    required this.heroGradient,
    required this.surfaceGradient,
    required this.premiumGradient,
  });

  final List<BoxShadow> cardShadows;
  final List<BoxShadow> glassShadows;
  final Gradient heroGradient;
  final Gradient surfaceGradient;
  final Gradient premiumGradient;

  @override
  AppThemeTokens copyWith({
    List<BoxShadow>? cardShadows,
    List<BoxShadow>? glassShadows,
    Gradient? heroGradient,
    Gradient? surfaceGradient,
    Gradient? premiumGradient,
  }) {
    return AppThemeTokens(
      cardShadows: cardShadows ?? this.cardShadows,
      glassShadows: glassShadows ?? this.glassShadows,
      heroGradient: heroGradient ?? this.heroGradient,
      surfaceGradient: surfaceGradient ?? this.surfaceGradient,
      premiumGradient: premiumGradient ?? this.premiumGradient,
    );
  }

  @override
  AppThemeTokens lerp(covariant ThemeExtension<AppThemeTokens>? other, double t) {
    if (other is! AppThemeTokens) {
      return this;
    }

    return AppThemeTokens(
      cardShadows: t < 0.5 ? cardShadows : other.cardShadows,
      glassShadows: t < 0.5 ? glassShadows : other.glassShadows,
      heroGradient: t < 0.5 ? heroGradient : other.heroGradient,
      surfaceGradient: t < 0.5 ? surfaceGradient : other.surfaceGradient,
      premiumGradient: t < 0.5 ? premiumGradient : other.premiumGradient,
    );
  }
}

extension ThemeDataTokensX on ThemeData {
  AppThemeTokens get tokens =>
      extension<AppThemeTokens>() ??
      AppThemeTokens(
        cardShadows: AppShadows.card(isDark: brightness == Brightness.dark),
        glassShadows: AppShadows.glass(isDark: brightness == Brightness.dark),
        heroGradient: AppGradients.hero,
        surfaceGradient: brightness == Brightness.dark ? AppGradients.dark : AppGradients.banner,
        premiumGradient: AppGradients.premium,
      );

  Color get appBackgroundColor =>
      brightness == Brightness.dark ? AppColors.backgroundDark : AppColors.backgroundLight;
}
