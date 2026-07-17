import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_gradients.dart';
import '../constants/app_radius.dart';
import '../constants/app_shadows.dart';
import 'app_text_styles.dart';
import 'app_theme_extensions.dart';

class AppTheme {
  static ThemeData get lightTheme {
    final scheme = _lightColorScheme();
    return _buildTheme(
      brightness: Brightness.light,
      scheme: scheme,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      surfaceColor: AppColors.cardLight,
      outlineColor: AppColors.borderLight,
      mutedColor: AppColors.mutedLight,
      themeTokens: AppThemeTokens(
        cardShadows: AppShadows.card(isDark: false),
        glassShadows: AppShadows.glass(isDark: false),
        heroGradient: AppGradients.hero,
        surfaceGradient: AppGradients.banner,
        premiumGradient: AppGradients.premium,
      ),
    );
  }

  static ThemeData get darkTheme {
    final scheme = _darkColorScheme();
    return _buildTheme(
      brightness: Brightness.dark,
      scheme: scheme,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      surfaceColor: AppColors.cardDark,
      outlineColor: AppColors.borderDark,
      mutedColor: AppColors.mutedDark,
      themeTokens: AppThemeTokens(
        cardShadows: AppShadows.card(isDark: true),
        glassShadows: AppShadows.glass(isDark: true),
        heroGradient: AppGradients.hero,
        surfaceGradient: AppGradients.dark,
        premiumGradient: AppGradients.premium,
      ),
    );
  }

  static ColorScheme _lightColorScheme() {
    return const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      tertiary: AppColors.success,
      surface: AppColors.cardLight,
      error: AppColors.error,
      onPrimary: AppColors.textLight,
      onSecondary: AppColors.textDark,
      onTertiary: AppColors.textDark,
      onSurface: AppColors.textLight,
      onError: AppColors.textDark,
      primaryContainer: AppColors.lightGreen,
      onPrimaryContainer: AppColors.darkPrimary,
      secondaryContainer: AppColors.surfaceLight,
      onSecondaryContainer: AppColors.textLight,
      tertiaryContainer: AppColors.lightGreen,
      onTertiaryContainer: AppColors.darkPrimary,
      errorContainer: AppColors.errorContainerLight,
      onErrorContainer: AppColors.error,
      surfaceVariant: Color(0xFFF0F4F8),
      onSurfaceVariant: AppColors.mutedLight,
      outline: AppColors.borderLight,
      outlineVariant: AppColors.dividerLight,
      shadow: AppColors.shadowLight,
      inverseSurface: AppColors.backgroundDark,
      onInverseSurface: AppColors.textDark,
      inversePrimary: AppColors.premium,
    );
  }

  static ColorScheme _darkColorScheme() {
    return const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      tertiary: AppColors.success,
      surface: AppColors.cardDark,
      error: AppColors.error,
      onPrimary: AppColors.textLight,
      onSecondary: AppColors.textLight,
      onTertiary: AppColors.textLight,
      onSurface: AppColors.textDark,
      onError: AppColors.textDark,
      primaryContainer: AppColors.darkPrimary,
      onPrimaryContainer: AppColors.textDark,
      secondaryContainer: AppColors.surfaceDark,
      onSecondaryContainer: AppColors.textDark,
      tertiaryContainer: AppColors.surfaceDark,
      onTertiaryContainer: AppColors.textDark,
      errorContainer: AppColors.errorContainerDark,
      onErrorContainer: AppColors.textDark,
      surfaceVariant: Color(0xFF202A36),
      onSurfaceVariant: AppColors.mutedDark,
      outline: AppColors.borderDark,
      outlineVariant: AppColors.dividerDark,
      shadow: AppColors.shadowDark,
      inverseSurface: AppColors.backgroundLight,
      onInverseSurface: AppColors.textLight,
      inversePrimary: AppColors.premium,
    );
  }

  static ThemeData _buildTheme({
    required Brightness brightness,
    required ColorScheme scheme,
    required Color scaffoldBackgroundColor,
    required Color surfaceColor,
    required Color outlineColor,
    required Color mutedColor,
    required AppThemeTokens themeTokens,
  }) {
    final isDark = brightness == Brightness.dark;
    final textTheme = AppTextStyles.textTheme(brightness);
    final radius = BorderRadius.circular(AppRadius.md);
    final cardRadius = BorderRadius.circular(AppRadius.lg);
    final sheetRadius = BorderRadius.vertical(top: Radius.circular(AppRadius.xl));

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      canvasColor: scaffoldBackgroundColor,
      cardColor: surfaceColor,
      dividerColor: outlineColor,
      splashColor: scheme.primary.withValues(alpha: 0.08),
      highlightColor: scheme.primary.withValues(alpha: 0.06),
      hoverColor: isDark ? AppColors.hoverDark : AppColors.hoverLight,
      focusColor: isDark ? AppColors.focusDark : AppColors.focusLight,
      disabledColor: isDark ? AppColors.disabledDark : AppColors.disabledLight,
      shadowColor: isDark ? AppColors.shadowDark : AppColors.shadowLight,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: scheme.onSurface),
        actionsIconTheme: IconThemeData(color: scheme.onSurface),
        titleTextStyle: textTheme.titleLarge,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surfaceColor.withValues(alpha: isDark ? 0.92 : 0.96),
        surfaceTintColor: Colors.transparent,
        indicatorColor: scheme.primaryContainer,
        labelTextStyle: MaterialStateProperty.resolveWith(
          (states) => textTheme.labelSmall?.copyWith(
                color: states.contains(MaterialState.selected) ? scheme.primary : mutedColor,
              ),
        ),
        iconTheme: MaterialStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(MaterialState.selected) ? scheme.primary : mutedColor,
          ),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surfaceColor,
        selectedItemColor: scheme.primary,
        unselectedItemColor: mutedColor,
        selectedLabelStyle: textTheme.labelSmall,
        unselectedLabelStyle: textTheme.labelSmall,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: surfaceColor.withValues(alpha: isDark ? 0.9 : 0.96),
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: cardRadius),
        shadowColor: Colors.transparent,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF121923) : AppColors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        hintStyle: textTheme.bodyMedium?.copyWith(color: mutedColor),
        labelStyle: textTheme.bodyMedium?.copyWith(color: mutedColor),
        floatingLabelStyle: textTheme.bodyMedium?.copyWith(color: scheme.primary),
        helperStyle: textTheme.bodySmall?.copyWith(color: mutedColor),
        prefixIconColor: mutedColor,
        suffixIconColor: mutedColor,
        enabledBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: outlineColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: scheme.primary, width: 1.3),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: scheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: scheme.error, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          disabledBackgroundColor: isDark ? AppColors.disabledDark : AppColors.disabledLight,
          disabledForegroundColor: isDark ? AppColors.mutedDark : AppColors.mutedLight,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          textStyle: textTheme.labelLarge,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: outlineColor),
          foregroundColor: scheme.onSurface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          shape: RoundedRectangleBorder(borderRadius: radius),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          textStyle: textTheme.labelLarge,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: isDark ? const Color(0xFF131B24) : AppColors.surfaceLight,
        selectedColor: scheme.primaryContainer,
        disabledColor: isDark ? AppColors.disabledDark : AppColors.disabledLight,
        secondarySelectedColor: scheme.secondaryContainer,
        labelStyle: textTheme.labelMedium?.copyWith(color: scheme.onSurface),
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(color: scheme.onPrimaryContainer),
        side: BorderSide(color: outlineColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surfaceColor.withValues(alpha: isDark ? 0.96 : 0.98),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surfaceColor.withValues(alpha: isDark ? 0.96 : 0.98),
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: surfaceColor,
        modalElevation: 0,
        shape: RoundedRectangleBorder(borderRadius: sheetRadius),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? AppColors.cardDark : AppColors.textLight,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: AppColors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
        elevation: 0,
      ),
      listTileTheme: ListTileThemeData(
        tileColor: Colors.transparent,
        iconColor: scheme.primary,
        textColor: scheme.onSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      ),
      dividerTheme: DividerThemeData(
        color: outlineColor,
        thickness: 1,
        space: 1,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return scheme.primary;
          }
          return isDark ? AppColors.mutedDark : AppColors.disabledLight;
        }),
        trackColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return scheme.primary.withOpacity(0.35);
          }
          return isDark ? AppColors.borderDark : AppColors.borderLight;
        }),
        trackOutlineColor: MaterialStateProperty.resolveWith((states) {
          return states.contains(MaterialState.selected) ? scheme.primary : outlineColor;
        }),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return scheme.primary;
          }
          return Colors.transparent;
        }),
        checkColor: MaterialStateProperty.all(scheme.onPrimary),
        side: BorderSide(color: outlineColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      radioTheme: RadioThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          return states.contains(MaterialState.selected) ? scheme.primary : mutedColor;
        }),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
        elevation: 0,
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: surfaceColor,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
        textStyle: textTheme.bodyMedium,
      ),
      menuTheme: MenuThemeData(
        style: MenuStyle(
          backgroundColor: MaterialStatePropertyAll(surfaceColor),
          surfaceTintColor: const MaterialStatePropertyAll(Colors.transparent),
          shape: MaterialStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
          ),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: outlineColor,
        circularTrackColor: outlineColor,
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: scheme.primary,
        inactiveTrackColor: outlineColor,
        thumbColor: scheme.primary,
        overlayColor: scheme.primary.withOpacity(0.12),
        valueIndicatorColor: scheme.primary,
        valueIndicatorTextStyle: textTheme.labelMedium?.copyWith(color: scheme.onPrimary),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: scheme.primary,
        unselectedLabelColor: mutedColor,
        dividerColor: outlineColor,
        indicator: UnderlineTabIndicator(
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        labelStyle: textTheme.labelLarge,
        unselectedLabelStyle: textTheme.labelLarge,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : AppColors.textLight,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        textStyle: textTheme.labelSmall?.copyWith(color: AppColors.white),
      ),
      iconTheme: IconThemeData(color: scheme.onSurface, size: 20),
      extensions: <ThemeExtension<dynamic>>[
        themeTokens,
      ],
    );
  }
}
