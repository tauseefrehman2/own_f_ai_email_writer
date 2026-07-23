import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_duration.dart';
import '../core/constants/app_decorations.dart';
import '../core/constants/app_gradients.dart';
import '../core/constants/app_radius.dart';
import '../core/constants/app_shadows.dart';
import '../core/constants/app_languages.dart';
import '../core/constants/app_output_formats.dart';
import '../core/extensions/context_extensions.dart';
import '../models/app_card_models.dart';
import '../models/app_entity_models.dart';

class AppPageScaffold extends StatelessWidget {
  const AppPageScaffold({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.actions,
    this.scrollable = true,
    this.fab,
    this.showAppBar = true,
    this.fixedHeader,
    this.showAppBarDivider = true,
    this.extendBehindAppBar = true,
    this.usePremiumGreenAppBar = false,
    this.showPremiumAppBarAccent = true,
    this.showPremiumAppBarGlows = true,
    this.premiumAppBarIcon,
    this.premiumAppBarIconSize,
    this.premiumAppBarLeadingOnTap,
    this.appBarBottom,
    this.appBarBottomHeight,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final List<Widget>? actions;
  final bool scrollable;
  final Widget? fab;
  final bool showAppBar;
  final Widget? fixedHeader;
  final bool showAppBarDivider;
  final bool extendBehindAppBar;
  final bool usePremiumGreenAppBar;
  final bool showPremiumAppBarAccent;
  final bool showPremiumAppBarGlows;
  final IconData? premiumAppBarIcon;
  final double? premiumAppBarIconSize;
  final VoidCallback? premiumAppBarLeadingOnTap;
  final Widget? appBarBottom;
  final double? appBarBottomHeight;

  @override
  Widget build(BuildContext context) {
    final dividerColor = context.isDarkMode
        ? AppColors.white.withValues(alpha: 0.08)
        : AppColors.forestGreen;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: showAppBar && extendBehindAppBar,
      backgroundColor: context.isDarkMode ? AppColors.backgroundDark : AppColors.backgroundLight,
      floatingActionButton: fab,
      appBar: showAppBar
          ? AppBar(
              toolbarHeight: usePremiumGreenAppBar ? 10.6.h : null,
              backgroundColor: usePremiumGreenAppBar ? Colors.transparent : null,
              foregroundColor: usePremiumGreenAppBar ? AppColors.white : null,
              surfaceTintColor: Colors.transparent,
              elevation: usePremiumGreenAppBar ? 0 : null,
              shadowColor: Colors.transparent,
              flexibleSpace: usePremiumGreenAppBar
                  ? ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(AppRadius.xl),
                      ),
                      child: Stack(
                        children: [
                          Container(
                            color: AppColors.forestGreen,
                          ),
                          if (showPremiumAppBarGlows) ...[
                            Positioned(
                              top: -5.h,
                              right: -10.w,
                              child: _AmbientGlow(
                                size: 28.w,
                                color: AppColors.mintSoft.withValues(alpha: 0.18),
                              ),
                            ),
                            Positioned(
                              bottom: -4.h,
                              left: 18.w,
                              child: _AmbientGlow(
                                size: 22.w,
                                color: AppColors.accent.withValues(alpha: 0.16),
                              ),
                            ),
                          ],
                          if (showPremiumAppBarAccent)
                            Positioned(
                              left: 4.w,
                              right: 4.w,
                              bottom: 0.9.h,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  width: 18.w,
                                  height: 0.45.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.mintSoft.withValues(alpha: 0.72),
                                    borderRadius: BorderRadius.circular(AppRadius.pill),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    )
                  : null,
              shape: usePremiumGreenAppBar
                  ? RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(AppRadius.xl),
                      ),
                    )
                  : null,
              leadingWidth: usePremiumGreenAppBar ? 16.w : null,
              leading: usePremiumGreenAppBar
                  ? Padding(
                      padding: EdgeInsets.only(left: 4.w),
                      child: Center(
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: premiumAppBarLeadingOnTap,
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            child: Container(
                              width: 10.w,
                              height: 10.w,
                              decoration: BoxDecoration(
                                color: AppColors.white.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(AppRadius.md),
                                border: Border.all(color: AppColors.white.withValues(alpha: 0.14)),
                              ),
                              child: Icon(
                                premiumAppBarIcon ?? Icons.auto_awesome_rounded,
                                color: AppColors.mintSoft,
                                size: premiumAppBarIconSize ?? 16.sp,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  : null,
              titleSpacing: usePremiumGreenAppBar ? 0 : 4.w,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: context.textTheme.titleMedium?.copyWith(
                      color: usePremiumGreenAppBar ? AppColors.white : null,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const Gap(2),
                    Text(
                      subtitle!,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: usePremiumGreenAppBar
                            ? AppColors.mintSoft.withValues(alpha: 0.88)
                            : context.colorScheme.onSurfaceVariant,
                        height: 1.25,
                      ),
                    ),
                  ],
                ],
              ),
              actions: actions,
              bottom: appBarBottom != null
                  ? PreferredSize(
                      preferredSize: Size.fromHeight(appBarBottomHeight ?? 7.6.h),
                      child: appBarBottom!,
                    )
                  : (showAppBarDivider
                      ? PreferredSize(
                          preferredSize: const Size.fromHeight(1),
                          child: Container(height: 1, color: dividerColor),
                        )
                      : null),
            )
          : null,
      body: Container(
        decoration: BoxDecoration(
          gradient: context.isDarkMode ? AppGradients.dark : AppGradients.banner,
        ),
        child: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              Positioned(
                top: -8.h,
                right: -18.w,
                child: _AmbientGlow(
                  size: 40.w,
                  color: AppColors.primary.withValues(alpha: context.isDarkMode ? 0.16 : 0.08),
                ),
              ),
              Positioned(
                top: 14.h,
                left: -12.w,
                child: _AmbientGlow(
                  size: 34.w,
                  color: AppColors.premium.withValues(alpha: context.isDarkMode ? 0.12 : 0.07),
                ),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 96.w),
                  child: fixedHeader != null
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: EdgeInsets.fromLTRB(4.w, 1.5.h, 4.w, 1.1.h),
                              child: fixedHeader!,
                            ),
                            if (showAppBarDivider) Container(height: 1, color: dividerColor),
                            Expanded(
                              child: scrollable
                                  ? SingleChildScrollView(
                                      padding: EdgeInsets.fromLTRB(4.w, 1.5.h, 4.w, 4.h),
                                      child: child,
                                    )
                                  : Padding(
                                      padding: EdgeInsets.fromLTRB(4.w, 1.5.h, 4.w, 4.h),
                                      child: child,
                                    ),
                            ),
                          ],
                        )
                      : (scrollable
                          ? SingleChildScrollView(
                              padding: EdgeInsets.fromLTRB(4.w, 1.5.h, 4.w, 4.h),
                              child: child,
                            )
                          : Padding(
                              padding: EdgeInsets.fromLTRB(4.w, 1.5.h, 4.w, 4.h),
                              child: child,
                            )),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AmbientGlow extends StatelessWidget {
  const _AmbientGlow({
    required this.size,
    required this.color,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color,
              color.withValues(alpha: 0.0),
            ],
          ),
        ),
      ),
    );
  }
}

class AppSearchBar extends StatelessWidget {
  const AppSearchBar({super.key, required this.hintText, this.onChanged, this.controller});

  final String hintText;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: context.isDarkMode ? AppColors.surfaceDark : AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: const Icon(Icons.search_rounded),
        ),
      ),
    );
  }
}

class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.expanded = true,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final button = DecoratedBox(
      decoration: BoxDecoration(
        gradient: AppGradients.button,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.primaryGlow(isDark: context.isDarkMode),
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.white,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
        ),
        icon: Icon(icon ?? Icons.flash_on_rounded, size: 18.sp),
        label: Text(label),
      ),
    );
    return expanded ? SizedBox(width: double.infinity, child: button) : button;
  }
}

class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.09) : AppColors.borderLight,
        ),
        backgroundColor: context.isDarkMode ? AppColors.cardDark.withValues(alpha: 0.7) : AppColors.white.withValues(alpha: 0.88),
      ),
      onPressed: onPressed,
      icon: Icon(icon ?? Icons.copy_rounded, size: 18.sp),
      label: Text(label),
    );
  }
}

class AppVoiceInputButton extends StatelessWidget {
  const AppVoiceInputButton({
    super.key,
    required this.isListening,
    required this.enabled,
    required this.onTap,
  });

  final bool isListening;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accentColor = enabled
        ? (isListening ? AppColors.primary : AppColors.accent)
        : context.colorScheme.outlineVariant;
    final backgroundColor = enabled
        ? (isListening ? AppColors.primary.withValues(alpha: 0.14) : (context.isDarkMode ? AppColors.cardDark : AppColors.surfaceLight))
        : (context.isDarkMode ? AppColors.cardDark : AppColors.surfaceLight);

    return Semantics(
      button: true,
      label: isListening ? 'Stop voice input' : 'Start voice input',
      child: AnimatedScale(
        duration: AppDuration.fast,
        scale: isListening ? 1.06 : 1.0,
        child: AnimatedContainer(
          duration: AppDuration.fast,
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            gradient: isListening ? AppGradients.button : null,
            color: isListening ? null : backgroundColor,
            shape: BoxShape.circle,
            border: Border.all(color: accentColor),
            boxShadow: isListening
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.16),
                      blurRadius: 18,
                      spreadRadius: 1,
                    ),
                  ]
                : const [],
          ),
          child: IconButton(
            onPressed: enabled ? onTap : null,
            icon: AnimatedSwitcher(
              duration: AppDuration.fast,
              transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
              child: Icon(
                isListening ? Icons.stop_rounded : Icons.mic_rounded,
                key: ValueKey<bool>(isListening),
                color: isListening ? AppColors.white : (enabled ? accentColor : context.colorScheme.outlineVariant),
              ),
            ),
            iconSize: 20.sp,
            tooltip: isListening ? 'Stop voice input' : 'Start voice input',
          ),
        ),
      ),
    );
  }
}

class AppSectionHeader extends StatelessWidget {
  const AppSectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.action,
  });

  final String title;
  final String subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.textTheme.titleLarge),
              const Gap(0),
              Text(
                subtitle,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (action != null) action!,
      ],
    );
  }
}

class AppGlassCard extends StatelessWidget {
  const AppGlassCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: padding ?? EdgeInsets.all(4.w),
          decoration: AppDecorations.glass(isDark: context.isDarkMode),
          child: child,
        ),
      ),
    );

    if (onTap == null) return card;
    return Material(
      color: Colors.transparent,
      child: InkWell(borderRadius: BorderRadius.circular(AppRadius.lg), onTap: onTap, child: card),
    );
  }
}

class AppStatCard extends StatelessWidget {
  const AppStatCard({super.key, required this.model});

  final StatCardModel model;

  @override
  Widget build(BuildContext context) {
    return AppGlassCard(
      padding: EdgeInsets.all(3.2.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(2.4.w),
                decoration: BoxDecoration(
                  color: model.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(model.icon, color: model.color, size: 16.sp),
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Text(
                  model.delta,
                  maxLines: 2,
                  textAlign: TextAlign.right,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelSmall?.copyWith(color: model.color),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.h),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(model.value, style: context.textTheme.headlineSmall),
          ),
          SizedBox(height: 0.4.h),
          Expanded(
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                model.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AppActionCard extends StatelessWidget {
  const AppActionCard({super.key, required this.model, required this.onTap});

  final ActionCardModel model;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = context.isDarkMode ? AppColors.white.withValues(alpha: 0.08) : AppColors.white.withValues(alpha: 0.18);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(4.w),
          decoration: AppDecorations.gradientCard(
            gradient: LinearGradient(
              colors: [model.gradientStart, model.gradientEnd],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            isDark: context.isDarkMode,
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    border: Border.all(color: borderColor),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.white.withValues(alpha: 0.12),
                        AppColors.white.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                right: -2.w,
                top: -1.h,
                child: Container(
                  width: 14.w,
                  height: 14.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.white.withOpacity(0.12),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(2.2.w),
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.16),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Icon(model.icon, color: AppColors.white, size: 16.sp),
                  ),
                  Gap(1.2.h),
                  Text(model.title, style: context.textTheme.titleMedium?.copyWith(color: AppColors.white)),
                  const Gap(4),
                  Text(
                    model.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall?.copyWith(color: AppColors.white.withOpacity(0.88)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppChip extends StatelessWidget {
  const AppChip({super.key, required this.label, this.selected = false, this.onTap});

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final backgroundColor = selected
        ? AppColors.primary
        : (isDark ? AppColors.cardDark : AppColors.lightGreen);
    final textColor = selected
        ? AppColors.white
        : (ThemeData.estimateBrightnessForColor(backgroundColor) == Brightness.dark
            ? AppColors.white
            : AppColors.textLight);

    return ChoiceChip(
      label: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.labelMedium?.copyWith(color: textColor),
      ),
      selected: selected,
      selectedColor: AppColors.primary,
      backgroundColor: backgroundColor,
      elevation: 0,
      pressElevation: 0,
      shadowColor: Colors.transparent,
      selectedShadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      labelPadding: EdgeInsets.symmetric(horizontal: 2.2.w),
      side: BorderSide(color: selected ? AppColors.primary : (isDark ? AppColors.borderDark : AppColors.borderLight)),
      onSelected: onTap == null ? null : (_) => onTap!(),
    );
  }
}

class AppCustomizationChips extends StatelessWidget {
  const AppCustomizationChips({
    super.key,
    required this.title,
    required this.values,
    required this.selected,
    required this.onChanged,
  });

  final String title;
  final List<String> values;
  final String selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.4.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 2.w,
            runSpacing: 1.h,
            children: values
                .map(
                  (value) => AppChip(
                    label: value,
                    selected: value == selected,
                    onTap: () => onChanged(value),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class AppLanguagePickerButton extends StatelessWidget {
  const AppLanguagePickerButton({
    super.key,
    required this.value,
    required this.onChanged,
    this.label = 'Output Language',
  });

  final String value;
  final ValueChanged<String> onChanged;
  final String label;

  @override
  Widget build(BuildContext context) {
    final selected = AppLanguageOptions.byLanguage(value);
    return Padding(
      padding: EdgeInsets.only(bottom: 1.4.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: () => showAppLanguagePickerBottomSheet(
            context,
            selectedLanguage: value,
            onSelected: onChanged,
          ),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(3.6.w),
            decoration: AppDecorations.card(isDark: context.isDarkMode),
            child: Row(
              children: [
                Container(
                  width: 12.w,
                  height: 12.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Text(selected.flag, style: TextStyle(fontSize: 22.sp)),
                ),
                SizedBox(width: 3.2.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: context.textTheme.labelMedium),
                      const Gap(2),
                      Text(
                        selected.displayName,
                        style: context.textTheme.titleMedium,
                      ),
                      const Gap(2),
                      Text(
                        'Tap to change the language and country',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down_rounded),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppOutputFormatButton extends StatelessWidget {
  const AppOutputFormatButton({
    super.key,
    required this.value,
    required this.onChanged,
    this.label = 'Output Format',
  });

  final String value;
  final ValueChanged<String> onChanged;
  final String label;

  @override
  Widget build(BuildContext context) {
    final selected = AppOutputFormats.byFormat(value);
    return Padding(
      padding: EdgeInsets.only(bottom: 1.4.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: () => showAppOutputFormatBottomSheet(
            context,
            selectedFormat: value,
            onSelected: onChanged,
          ),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(3.6.w),
            decoration: AppDecorations.card(isDark: context.isDarkMode),
            child: Row(
              children: [
                Container(
                  width: 12.w,
                  height: 12.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Icon(selected.icon, color: AppColors.primary, size: 22.sp),
                ),
                SizedBox(width: 3.2.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: context.textTheme.labelMedium),
                      const Gap(2),
                      Text(
                        selected.title,
                        style: context.textTheme.titleMedium,
                      ),
                      const Gap(2),
                      Text(
                        selected.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down_rounded),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppToolPreferencesButton extends StatelessWidget {
  const AppToolPreferencesButton({
    super.key,
    required this.tone,
    required this.length,
    required this.audience,
    required this.onToneChanged,
    required this.onLengthChanged,
    required this.onAudienceChanged,
    this.label = 'Preferences',
  });

  final String tone;
  final String length;
  final String audience;
  final ValueChanged<String> onToneChanged;
  final ValueChanged<String> onLengthChanged;
  final ValueChanged<String> onAudienceChanged;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.4.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: () => showAppToolPreferencesBottomSheet(
            context,
            tone: tone,
            length: length,
            audience: audience,
            onToneChanged: onToneChanged,
            onLengthChanged: onLengthChanged,
            onAudienceChanged: onAudienceChanged,
          ),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(3.6.w),
            decoration: AppDecorations.card(isDark: context.isDarkMode),
            child: Row(
              children: [
                Container(
                  width: 12.w,
                  height: 12.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: const Icon(Icons.tune_rounded, color: AppColors.primary),
                ),
                SizedBox(width: 3.2.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: context.textTheme.labelMedium),
                      const Gap(2),
                      Text(
                        '$tone \u2022 $length \u2022 $audience',
                        style: context.textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Gap(2),
                      Text(
                        'Tap to change tone, length, and audience',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down_rounded),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppTextPreferencesButton extends StatelessWidget {
  const AppTextPreferencesButton({
    super.key,
    required this.tone,
    required this.length,
    required this.emojiLevel,
    required this.onToneChanged,
    required this.onLengthChanged,
    required this.onEmojiLevelChanged,
    this.label = 'Customization',
    this.sheetTitle = 'Text Preferences',
  });

  final String tone;
  final String length;
  final String emojiLevel;
  final ValueChanged<String> onToneChanged;
  final ValueChanged<String> onLengthChanged;
  final ValueChanged<String> onEmojiLevelChanged;
  final String label;
  final String sheetTitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.4.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: () => showAppTextPreferencesBottomSheet(
            context,
            title: sheetTitle,
            tone: tone,
            length: length,
            emojiLevel: emojiLevel,
            onToneChanged: onToneChanged,
            onLengthChanged: onLengthChanged,
            onEmojiLevelChanged: onEmojiLevelChanged,
          ),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(3.6.w),
            decoration: AppDecorations.card(isDark: context.isDarkMode),
            child: Row(
              children: [
                Container(
                  width: 12.w,
                  height: 12.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Text('\u2728', style: TextStyle(fontSize: 22.sp)),
                ),
                SizedBox(width: 3.2.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: context.textTheme.labelMedium),
                      const Gap(2),
                      Text(
                        '$tone \u2022 $length \u2022 $emojiLevel',
                        style: context.textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Gap(2),
                      Text(
                        'Tap to change tone, length, and emoji level',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.tune_rounded),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> showAppTextPreferencesBottomSheet(
  BuildContext context, {
  String title = 'Text Preferences',
  required String tone,
  required String length,
  required String emojiLevel,
  required ValueChanged<String> onToneChanged,
  required ValueChanged<String> onLengthChanged,
  required ValueChanged<String> onEmojiLevelChanged,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) {
      return FractionallySizedBox(
        heightFactor: 0.9,
        child: ChangeNotifierProvider(
          create: (_) => _TextPreferencesViewModel(
            tone: tone,
            length: length,
            emojiLevel: emojiLevel,
          ),
          child: _TextPreferencesSheet(
            title: title,
            onToneChanged: onToneChanged,
            onLengthChanged: onLengthChanged,
            onEmojiLevelChanged: onEmojiLevelChanged,
          ),
        ),
      );
    },
  );
}

Future<void> showAppToolPreferencesBottomSheet(
  BuildContext context, {
  required String tone,
  required String length,
  required String audience,
  required ValueChanged<String> onToneChanged,
  required ValueChanged<String> onLengthChanged,
  required ValueChanged<String> onAudienceChanged,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) {
      return FractionallySizedBox(
        heightFactor: 0.9,
        child: ChangeNotifierProvider(
          create: (_) => _ToolPreferencesViewModel(
            tone: tone,
            length: length,
            audience: audience,
          ),
          child: _ToolPreferencesSheet(
            onToneChanged: onToneChanged,
            onLengthChanged: onLengthChanged,
            onAudienceChanged: onAudienceChanged,
          ),
        ),
      );
    },
  );
}

class _ToolPreferencesViewModel extends ChangeNotifier {
  _ToolPreferencesViewModel({
    required String tone,
    required String length,
    required String audience,
  })  : _tone = tone,
        _length = length,
        _audience = audience;

  String _tone;
  String _length;
  String _audience;

  String get tone => _tone;
  String get length => _length;
  String get audience => _audience;

  List<_PreferenceOption> get toneOptions => const [
        _PreferenceOption(label: 'Formal', emoji: '\u{1F642}'),
        _PreferenceOption(label: 'Conversational', emoji: '\u{1F4AC}'),
        _PreferenceOption(label: 'Casual', emoji: '\u{1F61C}'),
        _PreferenceOption(label: 'Friendly', emoji: '\u{1F91D}'),
        _PreferenceOption(label: 'Romantic', emoji: '\u{1F970}'),
        _PreferenceOption(label: 'Persuasive', emoji: '\u{1F3AF}'),
        _PreferenceOption(label: 'Confident', emoji: '\u{1F60E}'),
        _PreferenceOption(label: 'Professional', emoji: '\u{1F52C}'),
        _PreferenceOption(label: 'Humorous', emoji: '\u{1F923}'),
        _PreferenceOption(label: 'Poetic', emoji: '\u{1F3BC}'),
        _PreferenceOption(label: 'Empathetic', emoji: '\u{1F60A}'),
        _PreferenceOption(label: 'Optimistic', emoji: '\u{1F31F}'),
      ];

  List<_PreferenceOption> get lengthOptions => const [
        _PreferenceOption(label: 'Short', emoji: 'S'),
        _PreferenceOption(label: 'Medium', emoji: 'M'),
        _PreferenceOption(label: 'Long', emoji: 'L'),
      ];

  List<_PreferenceOption> get audienceOptions => const [
        _PreferenceOption(label: 'Client', emoji: '\u{1F464}'),
        _PreferenceOption(label: 'Manager', emoji: '\u{1F4BC}'),
        _PreferenceOption(label: 'Team', emoji: '\u{1F465}'),
        _PreferenceOption(label: 'Friend', emoji: '\u{1F91D}'),
        _PreferenceOption(label: 'Customer', emoji: '\u{1F6CD}'),
        _PreferenceOption(label: 'Lead', emoji: '\u{1F4CB}'),
        _PreferenceOption(label: 'Prospect', emoji: '\u{1F50D}'),
        _PreferenceOption(label: 'Boss', emoji: '\u{1F451}'),
      ];

  void selectTone(String value) {
    _tone = value;
    notifyListeners();
  }

  void selectLength(String value) {
    _length = value;
    notifyListeners();
  }

  void selectAudience(String value) {
    _audience = value;
    notifyListeners();
  }
}

class _ToolPreferencesSheet extends StatelessWidget {
  const _ToolPreferencesSheet({
    required this.onToneChanged,
    required this.onLengthChanged,
    required this.onAudienceChanged,
  });

  final ValueChanged<String> onToneChanged;
  final ValueChanged<String> onLengthChanged;
  final ValueChanged<String> onAudienceChanged;

  @override
  Widget build(BuildContext context) {
    return Consumer<_ToolPreferencesViewModel>(
      builder: (context, vm, _) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(4.w, 1.6.h, 4.w, 2.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('Text Preferences', style: context.textTheme.titleLarge),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                Text(
                  'Choose tone, length, and audience for the generator.',
                  style: context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant),
                ),
                SizedBox(height: 1.6.h),
                Expanded(
                  child: ListView(
                    children: [
                      _PreferenceSection(
                        title: '\u{1F3AD} Writing Tone',
                        children: vm.toneOptions.map((option) {
                          final selected = vm.tone == option.label;
                          return _PreferencePill(
                            label: option.label,
                            icon: option.emoji,
                            selected: selected,
                            onTap: () {
                              vm.selectTone(option.label);
                              onToneChanged(option.label);
                            },
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 2.2.h),
                      _PreferenceSection(
                        title: '\u{1F4CF} Length',
                        children: vm.lengthOptions.map((option) {
                          final selected = vm.length == option.label;
                          return _PreferencePill(
                            label: option.label,
                            icon: option.emoji,
                            selected: selected,
                            onTap: () {
                              vm.selectLength(option.label);
                              onLengthChanged(option.label);
                            },
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 2.2.h),
                      _PreferenceSection(
                        title: '\u{1F465} Audience',
                        children: vm.audienceOptions.map((option) {
                          final selected = vm.audience == option.label;
                          return _PreferencePill(
                            label: option.label,
                            icon: option.emoji,
                            selected: selected,
                            onTap: () {
                              vm.selectAudience(option.label);
                              onAudienceChanged(option.label);
                            },
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TextPreferencesViewModel extends ChangeNotifier {
  _TextPreferencesViewModel({
    required String tone,
    required String length,
    required String emojiLevel,
  })  : _tone = tone,
        _length = length,
        _emojiLevel = emojiLevel;

  String _tone;
  String _length;
  String _emojiLevel;

  String get tone => _tone;
  String get length => _length;
  String get emojiLevel => _emojiLevel;

  List<_PreferenceOption> get toneOptions => const [
        _PreferenceOption(label: 'Formal', emoji: '\u{1F642}'),
        _PreferenceOption(label: 'Conversational', emoji: '\u{1F4AC}'),
        _PreferenceOption(label: 'Casual', emoji: '\u{1F642}'),
        _PreferenceOption(label: 'Friendly', emoji: '\u{1F91D}'),
        _PreferenceOption(label: 'Romantic', emoji: '\u{1F970}'),
        _PreferenceOption(label: 'Persuasive', emoji: '\u{1F3AF}'),
        _PreferenceOption(label: 'Confident', emoji: '\u{1F60E}'),
        _PreferenceOption(label: 'Sarcastic', emoji: '\u{1F608}'),
        _PreferenceOption(label: 'Professional', emoji: '\u{1F52C}'),
        _PreferenceOption(label: 'Humorous', emoji: '\u{1F923}'),
        _PreferenceOption(label: 'Poetic', emoji: '\u{1F3BC}'),
        _PreferenceOption(label: 'Academic', emoji: '\u{1F4D6}'),
        _PreferenceOption(label: 'Insightful', emoji: '\u{1F914}'),
        _PreferenceOption(label: 'Authoritative', emoji: '\u{1F451}'),
        _PreferenceOption(label: 'Empathetic', emoji: '\u{1F60A}'),
        _PreferenceOption(label: 'Cautionary', emoji: '\u26A0\uFE0F'),
        _PreferenceOption(label: 'Optimistic', emoji: '\u{1F31F}'),
      ];

  List<_PreferenceOption> get lengthOptions => const [
        _PreferenceOption(label: 'Short', emoji: 'Short'),
        _PreferenceOption(label: 'Medium', emoji: 'Medium'),
        _PreferenceOption(label: 'Long', emoji: 'Long'),
      ];

  List<_PreferenceOption> get emojiOptions => const [
        _PreferenceOption(label: 'No Emoji', emoji: '\u{1F64A}'),
        _PreferenceOption(label: 'Some Emoji', emoji: '\u{1F44C}'),
        _PreferenceOption(label: 'More Emoji', emoji: '\u{1F680}'),
      ];

  void selectTone(String value) {
    _tone = value;
    notifyListeners();
  }

  void selectLength(String value) {
    _length = value;
    notifyListeners();
  }

  void selectEmojiLevel(String value) {
    _emojiLevel = value;
    notifyListeners();
  }
}

class _PreferenceOption {
  const _PreferenceOption({required this.label, required this.emoji});

  final String label;
  final String emoji;
}

class _TextPreferencesSheet extends StatelessWidget {
  const _TextPreferencesSheet({
    required this.title,
    required this.onToneChanged,
    required this.onLengthChanged,
    required this.onEmojiLevelChanged,
  });

  final String title;
  final ValueChanged<String> onToneChanged;
  final ValueChanged<String> onLengthChanged;
  final ValueChanged<String> onEmojiLevelChanged;

  @override
  Widget build(BuildContext context) {
    return Consumer<_TextPreferencesViewModel>(
      builder: (context, vm, _) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(4.w, 1.6.h, 4.w, 2.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(title, style: context.textTheme.titleLarge),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                Text(
                  'Choose the style and feel of your generated text.',
                  style: context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant),
                ),
                SizedBox(height: 1.6.h),
                Expanded(
                  child: ListView(
                    children: [
                      _PreferenceSection(
                        title: '\u{1F4CF} Email Length',
                        children: vm.lengthOptions.map((option) {
                          final selected = vm.length == option.label;
                          return _PreferencePill(
                            label: option.label,
                            icon: option.emoji,
                            selected: selected,
                            onTap: () {
                              vm.selectLength(option.label);
                              onLengthChanged(option.label);
                            },
                          );
                        }).toList(),
                        segmented: true,
                      ),
                      SizedBox(height: 2.2.h),
                      _PreferenceSection(
                        title: '\u{1F3AD} Writing Tone',
                        children: vm.toneOptions.map((option) {
                          final selected = vm.tone == option.label;
                          return _PreferencePill(
                            label: option.label,
                            icon: option.emoji,
                            selected: selected,
                            onTap: () {
                              vm.selectTone(option.label);
                              onToneChanged(option.label);
                            },
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 2.2.h),
                      _PreferenceSection(
                        title: '\u{1F60A} Use Emoji',
                        children: vm.emojiOptions.map((option) {
                          final selected = vm.emojiLevel == option.label;
                          return _PreferencePill(
                            label: option.label,
                            icon: option.emoji,
                            selected: selected,
                            onTap: () {
                              vm.selectEmojiLevel(option.label);
                              onEmojiLevelChanged(option.label);
                            },
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 2.h),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _PreferenceSection extends StatelessWidget {
  const _PreferenceSection({
    required this.title,
    required this.children,
    this.segmented = false,
  });

  final String title;
  final List<Widget> children;
  final bool segmented;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemCount = children.length;
        final maxColumns = segmented ? 3 : 4;
        final availableColumns = constraints.maxWidth >= 700
            ? maxColumns
            : constraints.maxWidth >= 500
                ? math.min(maxColumns, 3)
                : math.min(maxColumns, 2);
        final columns = math.max(1, math.min(itemCount, availableColumns));
        final spacing = 2.w;
        final itemWidth = ((constraints.maxWidth - (spacing * (columns - 1))) / columns).clamp(98.0, constraints.maxWidth).toDouble();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: context.textTheme.titleMedium),
            const Gap(8),
            Wrap(
              spacing: spacing,
              runSpacing: 1.2.h,
              children: children
                  .map(
                    (child) => SizedBox(
                      width: itemWidth,
                      child: child,
                    ),
                  )
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}

class _PreferencePill extends StatelessWidget {
  const _PreferencePill({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = selected ? AppColors.primary : (context.isDarkMode ? AppColors.cardDark : AppColors.surfaceLight);
    final textColor = selected ? AppColors.white : context.colorScheme.onSurface;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppDuration.fast,
          padding: EdgeInsets.symmetric(horizontal: 2.8.w, vertical: 1.2.h),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: selected ? AppColors.primary : context.colorScheme.outlineVariant,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(icon, style: TextStyle(fontSize: 16.sp)),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelLarge?.copyWith(color: textColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> showAppLanguagePickerBottomSheet(
  BuildContext context, {
  required String selectedLanguage,
  required ValueChanged<String> onSelected,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) {
      return FractionallySizedBox(
        heightFactor: 0.9,
        child: ChangeNotifierProvider(
          create: (_) => _LanguagePickerViewModel(selectedLanguage),
          child: _LanguagePickerSheet(
            onSelected: onSelected,
          ),
        ),
      );
    },
  );
}

Future<void> showAppOutputFormatBottomSheet(
  BuildContext context, {
  required String selectedFormat,
  required ValueChanged<String> onSelected,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) {
      return FractionallySizedBox(
        heightFactor: 0.9,
        child: ChangeNotifierProvider(
          create: (_) => _OutputFormatViewModel(selectedFormat),
          child: _OutputFormatSheet(onSelected: onSelected),
        ),
      );
    },
  );
}

class _OutputFormatViewModel extends ChangeNotifier {
  _OutputFormatViewModel(this.selectedFormat) {
    searchController.addListener(_onSearchChanged);
  }

  final String selectedFormat;
  final TextEditingController searchController = TextEditingController();
  String _query = '';

  List<AppOutputFormatOption> get filteredFormats {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return AppOutputFormats.all;
    return AppOutputFormats.all.where((option) {
      return option.searchIndex.toLowerCase().contains(query);
    }).toList(growable: false);
  }

  void _onSearchChanged() {
    final nextQuery = searchController.text;
    if (_query == nextQuery) return;
    _query = nextQuery;
    notifyListeners();
  }

  @override
  void dispose() {
    searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    super.dispose();
  }
}

class _OutputFormatSheet extends StatelessWidget {
  const _OutputFormatSheet({required this.onSelected});

  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Consumer<_OutputFormatViewModel>(
      builder: (context, vm, _) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(4.w, 1.6.h, 4.w, 2.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('Choose Output Format', style: context.textTheme.titleLarge),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                Text(
                  'Pick the channel where your generated text will be used.',
                  style: context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant),
                ),
                SizedBox(height: 1.6.h),
                AppSearchBar(
                  hintText: 'Search output formats',
                  controller: vm.searchController,
                ),
                SizedBox(height: 1.6.h),
                Row(
                  children: [
                    AppTag(label: '${vm.filteredFormats.length} formats'),
                    const Spacer(),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ],
                ),
                SizedBox(height: 0.8.h),
                Expanded(
                  child: ListView.separated(
                    itemCount: vm.filteredFormats.length,
                    separatorBuilder: (_, __) => SizedBox(height: 1.2.h),
                    itemBuilder: (_, index) {
                      final option = vm.filteredFormats[index];
                      final isSelected = option.format.toLowerCase() == vm.selectedFormat.toLowerCase();
                      return AppGlassCard(
                        onTap: () {
                          onSelected(option.format);
                          Navigator.pop(context);
                        },
                        padding: EdgeInsets.all(3.4.w),
                        child: Row(
                          children: [
                            Container(
                              width: 12.w,
                              height: 12.w,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(AppRadius.md),
                              ),
                              child: Icon(option.icon, color: AppColors.primary, size: 22.sp),
                            ),
                            SizedBox(width: 3.2.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(option.title, style: context.textTheme.titleMedium),
                                      ),
                                      if (isSelected)
                                        const Icon(Icons.check_circle_rounded, color: AppColors.primary),
                                    ],
                                  ),
                                  const Gap(2),
                                  Text(
                                    option.description,
                                    style: context.textTheme.bodySmall?.copyWith(
                                      color: context.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _LanguagePickerViewModel extends ChangeNotifier {
  _LanguagePickerViewModel(this.selectedLanguage) {
    searchController.addListener(_onSearchChanged);
  }

  final String selectedLanguage;
  final TextEditingController searchController = TextEditingController();
  String _query = '';

  String get query => _query;

  List<AppLanguageOption> get filteredLanguages {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return AppLanguageOptions.all;
    return AppLanguageOptions.all.where((option) {
      return option.language.toLowerCase().contains(query) ||
          option.country.toLowerCase().contains(query) ||
          option.nativeName.toLowerCase().contains(query);
    }).toList(growable: false);
  }

  void _onSearchChanged() {
    final nextQuery = searchController.text;
    if (_query == nextQuery) return;
    _query = nextQuery;
    notifyListeners();
  }

  @override
  void dispose() {
    searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    super.dispose();
  }
}

class _LanguagePickerSheet extends StatelessWidget {
  const _LanguagePickerSheet({required this.onSelected});

  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Consumer<_LanguagePickerViewModel>(
      builder: (context, vm, _) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(4.w, 1.6.h, 4.w, 2.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 18.w,
                    height: 0.6.h,
                    decoration: BoxDecoration(
                      color: context.colorScheme.onSurfaceVariant.withOpacity(0.28),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                  ),
                ),
                SizedBox(height: 1.8.h),
                Text('Choose Output Language', style: context.textTheme.titleLarge),
                const Gap(4),
                Text(
                  'Search by language, country, or native name.',
                  style: context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant),
                ),
                SizedBox(height: 1.6.h),
                AppSearchBar(
                  hintText: 'Search languages',
                  controller: vm.searchController,
                ),
                SizedBox(height: 1.6.h),
                Row(
                  children: [
                    AppTag(label: '${vm.filteredLanguages.length} languages'),
                    const Spacer(),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ],
                ),
                SizedBox(height: 0.8.h),
                Expanded(
                  child: ListView.separated(
                    itemCount: vm.filteredLanguages.length,
                    separatorBuilder: (_, __) => SizedBox(height: 1.2.h),
                    itemBuilder: (_, index) {
                      final option = vm.filteredLanguages[index];
                      final isSelected = option.language.toLowerCase() == vm.selectedLanguage.toLowerCase();
                      return AppGlassCard(
                        onTap: () {
                          onSelected(option.language);
                          Navigator.pop(context);
                        },
                        padding: EdgeInsets.all(3.4.w),
                        child: Row(
                          children: [
                            Container(
                              width: 12.w,
                              height: 12.w,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(AppRadius.md),
                              ),
                              child: Text(option.flag, style: TextStyle(fontSize: 22.sp)),
                            ),
                            SizedBox(width: 3.2.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(option.displayName, style: context.textTheme.titleMedium),
                                      ),
                                      if (isSelected)
                                        const Icon(Icons.check_circle_rounded, color: AppColors.primary),
                                    ],
                                  ),
                                  const Gap(2),
                                  Text(
                                    option.nativeName,
                                    style: context.textTheme.bodySmall?.copyWith(
                                      color: context.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class AppBadge extends StatelessWidget {
  const AppBadge({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = context.isDarkMode
        ? color.withValues(alpha: 0.20)
        : color.withValues(alpha: 0.12);
    final textColor = context.isDarkMode ? color : AppColors.textLight;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 0.8.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: color.withValues(alpha: context.isDarkMode ? 0.28 : 0.14),
        ),
      ),
      child: Text(label, style: context.textTheme.labelSmall?.copyWith(color: textColor)),
    );
  }
}

class AppTag extends StatelessWidget {
  const AppTag({super.key, required this.label, this.isPremium = false});

  final String label;
  final bool isPremium;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isPremium
        ? AppColors.premium.withValues(alpha: context.isDarkMode ? 0.22 : 0.18)
        : (context.isDarkMode ? AppColors.mintSoft.withValues(alpha: 0.16) : AppColors.lightGreen.withValues(alpha: 0.24));
    final textColor = isPremium
        ? (context.isDarkMode ? AppColors.mintSoft : AppColors.premium)
        : (ThemeData.estimateBrightnessForColor(backgroundColor) == Brightness.dark ? AppColors.white : AppColors.textLight);

    final tag = Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.7.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(
            color: isPremium
                ? (context.isDarkMode ? AppColors.mintSoft.withValues(alpha: 0.34) : AppColors.premium.withValues(alpha: 0.34))
                : (context.isDarkMode ? AppColors.mintSoft.withValues(alpha: 0.16) : AppColors.borderLight),
          ),
        ),
        child: Text(label, style: context.textTheme.labelSmall?.copyWith(color: textColor)),
    );

    if (!isPremium) {
      return tag;
    }

    return Shimmer.fromColors(
      baseColor: backgroundColor,
      highlightColor: AppColors.premium.withValues(alpha: context.isDarkMode ? 0.28 : 0.34),
      period: const Duration(milliseconds: 2600),
      child: tag,
    );
  }
}

class AppFavoriteIconButton extends StatelessWidget {
  const AppFavoriteIconButton({
    super.key,
    required this.isFavorite,
    required this.onPressed,
    this.size = 20,
    this.showBackground = true,
  });

  final bool isFavorite;
  final VoidCallback onPressed;
  final double size;
  final bool showBackground;

  @override
  Widget build(BuildContext context) {
    final buttonColor = context.isDarkMode ? AppColors.mintSoft : AppColors.accent;
    final button = IconButton(
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minHeight: 36, minWidth: 36),
      onPressed: onPressed,
      icon: Icon(
        isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
        color: buttonColor,
        size: size.sp,
      ),
    );

    if (!showBackground) return button;

    return Container(
      decoration: BoxDecoration(
        color: context.isDarkMode ? AppColors.mintSoft.withValues(alpha: 0.12) : AppColors.accent.withValues(alpha: 0.10),
        shape: BoxShape.circle,
        border: Border.all(
          color: context.isDarkMode ? AppColors.mintSoft.withValues(alpha: 0.18) : AppColors.accent.withValues(alpha: 0.14),
        ),
      ),
      child: button,
    );
  }
}

class AppTimelineTile extends StatelessWidget {
  const AppTimelineTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leading,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final Widget leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        leading,
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.textTheme.titleSmall),
              const Gap(2),
              Text(
                subtitle,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({super.key, required this.title, required this.subtitle, this.icon});

  final String title;
  final String subtitle;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.12),
                border: Border.all(
                  color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.08) : AppColors.borderLight,
                ),
              ),
              child: Icon(icon ?? Icons.inbox_rounded, size: 22.sp, color: AppColors.primary),
            ),
            Gap(2.h),
            Text(title, style: context.textTheme.titleLarge),
            const Gap(4),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 74.w),
              child: Text(
                subtitle,
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium?.copyWith(color: context.colorScheme.onSurfaceVariant),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AppLoadingState extends StatelessWidget {
  const AppLoadingState({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(6.w),
        child: AppGlassCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _AppShimmerBlock(height: 2.h, width: 32.w, borderRadius: AppRadius.md),
              Gap(1.4.h),
              _AppShimmerBlock(height: 1.4.h, width: 68.w, borderRadius: AppRadius.md),
              Gap(0.9.h),
              _AppShimmerBlock(height: 1.4.h, width: 52.w, borderRadius: AppRadius.md),
              Gap(2.h),
              Text(
                message,
                style: context.textTheme.bodyMedium?.copyWith(color: context.colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppShimmerBlock extends StatelessWidget {
  const _AppShimmerBlock({
    required this.height,
    required this.width,
    required this.borderRadius,
  });

  final double height;
  final double width;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final base = context.isDarkMode ? AppColors.surfaceDark : AppColors.surfaceLight;
    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: context.isDarkMode ? AppColors.white.withValues(alpha: 0.08) : AppColors.white,
      period: const Duration(milliseconds: 1800),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: base,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

class AppErrorState extends StatelessWidget {
  const AppErrorState({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(6.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline_rounded, size: 28.sp, color: AppColors.error),
            Gap(2.h),
            Text(message, textAlign: TextAlign.center, style: context.textTheme.bodyLarge),
            const Gap(12),
            AppPrimaryButton(label: 'Retry', onPressed: onRetry, icon: Icons.refresh_rounded),
          ],
        ),
      ),
    );
  }
}

class AppConfirmationDialog extends StatelessWidget {
  const AppConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    required this.onConfirm,
  });

  final String title;
  final String message;
  final VoidCallback onConfirm;

  static Future<void> show(
    BuildContext context, {
    required String title,
    required String message,
    required VoidCallback onConfirm,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => AppConfirmationDialog(
        title: title,
        message: message,
        onConfirm: onConfirm,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 7.w),
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(5.w),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : AppColors.white,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(
            color: isDark ? AppColors.white.withValues(alpha: 0.08) : AppColors.forestGreen.withValues(alpha: 0.10),
          ),
          boxShadow: AppShadows.large(isDark: isDark),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 12.w,
                  height: 12.w,
                  decoration: BoxDecoration(
                    color: AppColors.error.withValues(alpha: isDark ? 0.16 : 0.10),
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Icon(Icons.delete_outline_rounded, color: AppColors.error, size: 19.sp),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                      height: 1.15,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 1.6.h),
            Text(
              message,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                height: 1.45,
              ),
            ),
            SizedBox(height: 2.4.h),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 5.4.h,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: isDark ? AppColors.white.withValues(alpha: 0.10) : AppColors.borderLight,
                        ),
                        backgroundColor: isDark
                            ? AppColors.cardDark.withValues(alpha: 0.72)
                            : AppColors.white.withValues(alpha: 0.90),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        'Cancel',
                        style: context.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: SizedBox(
                    height: 5.4.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.error,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        onConfirm();
                      },
                      child: Text(
                        'Delete',
                        style: context.textTheme.labelLarge?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AppSectionGrid extends StatelessWidget {
  const AppSectionGrid({
    super.key,
    required this.children,
    this.crossAxisCount = 2,
    this.childAspectRatio = 1.35,
  });

  final List<Widget> children;
  final int crossAxisCount;
  final double childAspectRatio;

  @override
  Widget build(BuildContext context) {
    return AnimationLimiter(
      child: GridView.count(
        crossAxisCount: crossAxisCount,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 2.h,
        crossAxisSpacing: 3.w,
        childAspectRatio: childAspectRatio,
        children: AnimationConfiguration.toStaggeredList(
          duration: AppDuration.medium,
          childAnimationBuilder: (widget) => ScaleAnimation(
            child: FadeInAnimation(child: widget),
          ),
          children: children,
        ),
      ),
    );
  }
}

class AppSlidableCard extends StatelessWidget {
  const AppSlidableCard({
    super.key,
    required this.child,
    this.onEdit,
    this.onDelete,
    this.onCopy,
    this.onShare,
  });

  final Widget child;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onCopy;
  final VoidCallback? onShare;

  @override
  Widget build(BuildContext context) {
    final actions = <Widget>[
      if (onCopy != null)
        SlidableAction(
          onPressed: (_) => onCopy!(),
          backgroundColor: AppColors.primary,
          icon: Icons.copy_rounded,
          label: 'Copy',
        ),
      if (onShare != null)
        SlidableAction(
          onPressed: (_) => onShare!(),
          backgroundColor: AppColors.accent,
          icon: Icons.share_rounded,
          label: 'Share',
        ),
      if (onEdit != null)
        SlidableAction(
          onPressed: (_) => onEdit!(),
          backgroundColor: AppColors.warning,
          icon: Icons.edit_rounded,
          label: 'Edit',
        ),
      if (onDelete != null)
        SlidableAction(
          onPressed: (_) => onDelete!(),
          backgroundColor: AppColors.error,
          icon: Icons.delete_rounded,
          label: 'Delete',
        ),
    ];

    return Slidable(
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        children: actions,
      ),
      child: child,
    );
  }
}
