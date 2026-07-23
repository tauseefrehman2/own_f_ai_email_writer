import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_decorations.dart';
import '../../core/constants/app_gradients.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/constants/app_strings.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/helpers/app_ui_actions.dart';
import '../../core/routes/app_routes.dart';
import '../../data/repositories/app_repository.dart';
import '../../models/app_card_models.dart';
import '../../models/app_entity_models.dart';
import '../../viewmodels/feature_viewmodels.dart';
import '../../viewmodels/theme_viewmodel.dart';
import '../../widgets/app_widgets.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) => const SettingsPageContent();
}

class SettingsPageContent extends StatelessWidget {
  const SettingsPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeViewModel, SettingsViewModel>(
      builder: (context, themeVm, vm, _) {
        final repository = context.read<AppRepository>();
        return AppPageScaffold(
          title: 'Settings',
          subtitle: 'Personalize your writing workspace',
          showAppBarDivider: false,
          extendBehindAppBar: false,
          usePremiumGreenAppBar: true,
          showPremiumAppBarAccent: false,
          showPremiumAppBarGlows: true,
          premiumAppBarIcon: Icons.arrow_back_rounded,
          premiumAppBarIconSize: 18.sp,
          premiumAppBarLeadingOnTap: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SettingsHeroPanel(
                themeMode: vm.themeMode,
                notificationsEnabled: vm.notificationsEnabled,
                fontScale: themeVm.fontScale,
              ),
              SizedBox(height: 1.8.h),
              const _SettingsSectionTitle(
                title: 'Appearance',
                subtitle: 'Control how the app feels while you write',
                icon: Icons.palette_outlined,
              ),
              SizedBox(height: 1.h),
              _SettingsThemeTile(
                mode: vm.themeMode,
                onChanged: vm.setThemeMode,
              ),
              SizedBox(height: 1.1.h),
              _SettingsToggleTile(
                icon: Icons.notifications_none_rounded,
                title: 'Notifications',
                subtitle: 'Receive reminders and writing updates',
                value: vm.notificationsEnabled,
                onChanged: vm.toggleNotifications,
              ),
              SizedBox(height: 1.1.h),
              _SettingsFontSizeTile(
                fontScale: themeVm.fontScale,
                onChanged: vm.setFontScale,
              ),
              SizedBox(height: 2.2.h),
              const _SettingsSectionTitle(
                title: 'Support',
                subtitle: 'Useful links and app actions',
                icon: Icons.support_agent_rounded,
              ),
              SizedBox(height: 1.h),
              _SettingsSupportSection(
                items: const ['About', 'Privacy', 'Terms', 'Rate App', 'Share App', 'Feedback'],
              ),
              SizedBox(height: 2.2.h),
              const _SettingsSectionTitle(
                title: 'App Data',
                subtitle: 'Local frontend records available right now',
                icon: Icons.data_usage_rounded,
              ),
              SizedBox(height: 1.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _SettingsDataChip(label: 'Clients', value: '${repository.clients.length}'),
                    SizedBox(width: 2.2.w),
                    _SettingsDataChip(label: 'Projects', value: '${repository.projects.length}'),
                    SizedBox(width: 2.2.w),
                    _SettingsDataChip(label: 'History', value: '${repository.historyMessages.length}'),
                    SizedBox(width: 2.2.w),
                    _SettingsDataChip(label: 'Templates', value: '${repository.templates.length}'),
                    SizedBox(width: 2.2.w),
                    _SettingsDataChip(label: 'Tools', value: '${repository.aiTools.length}'),
                  ],
                ),
              ),
              SizedBox(height: 9.h),
            ],
          ),
        );
      },
    );
  }
}

class _SettingsHeroPanel extends StatelessWidget {
  const _SettingsHeroPanel({
    required this.themeMode,
    required this.notificationsEnabled,
    required this.fontScale,
  });

  final ThemeMode themeMode;
  final bool notificationsEnabled;
  final double fontScale;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    final themeLabel = switch (themeMode) {
      ThemeMode.light => 'Light',
      ThemeMode.dark => 'Dark',
      _ => 'System',
    };

    return Container(
      padding: EdgeInsets.fromLTRB(4.w, 1.8.h, 4.w, 1.6.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark.withValues(alpha: 0.92) : AppColors.white.withValues(alpha: 0.98),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(
          color: isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.forestGreen.withValues(alpha: 0.10),
        ),
        boxShadow: AppShadows.small(isDark: isDark),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 12.w,
                height: 12.w,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: isDark ? 0.13 : 0.10),
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(color: accent.withValues(alpha: 0.14)),
                ),
                child: Icon(Icons.tune_rounded, color: accent, size: 18.sp),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Executive Controls',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                        height: 1.08,
                      ),
                    ),
                    SizedBox(height: 0.35.h),
                    Text(
                      'Fine tune the app for your daily workflow.',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 1.5.h),
          Row(
            children: [
              Expanded(
                child: _SettingsHeroMetric(
                  label: 'Theme',
                  value: themeLabel,
                  icon: Icons.dark_mode_outlined,
                ),
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: _SettingsHeroMetric(
                  label: 'Alerts',
                  value: notificationsEnabled ? 'On' : 'Off',
                  icon: Icons.notifications_active_outlined,
                ),
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: _SettingsHeroMetric(
                  label: 'Font',
                  value: '${(fontScale * 100).round()}%',
                  icon: Icons.format_size_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsHeroMetric extends StatelessWidget {
  const _SettingsHeroMetric({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final accent = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.2.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: context.isDarkMode ? AppColors.surfaceDark.withValues(alpha: 0.54) : AppColors.backgroundSoft.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: accent.withValues(alpha: 0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accent, size: 14.5.sp),
          SizedBox(height: 0.7.h),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.labelLarge?.copyWith(
              color: accent,
              fontWeight: FontWeight.w900,
              height: 1,
            ),
          ),
          SizedBox(height: 0.25.h),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsSectionTitle extends StatelessWidget {
  const _SettingsSectionTitle({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final accent = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;
    return Row(
      children: [
        Container(
          width: 8.8.w,
          height: 8.8.w,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: context.isDarkMode ? 0.12 : 0.08),
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: accent.withValues(alpha: 0.12)),
          ),
          child: Icon(icon, color: accent, size: 15.sp),
        ),
        SizedBox(width: 2.6.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
              ),
              SizedBox(height: 0.2.h),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingsThemeTile extends StatelessWidget {
  const _SettingsThemeTile({
    required this.mode,
    required this.onChanged,
  });

  final ThemeMode mode;
  final ValueChanged<ThemeMode> onChanged;

  @override
  Widget build(BuildContext context) {
    const items = [
      (mode: ThemeMode.light, icon: Icons.light_mode_rounded, label: 'Light'),
      (mode: ThemeMode.system, icon: Icons.laptop_mac_rounded, label: 'System'),
      (mode: ThemeMode.dark, icon: Icons.dark_mode_rounded, label: 'Dark'),
    ];
    final resolvedIndex = items.indexWhere((item) => item.mode == mode);
    final selectedIndex = resolvedIndex < 0 ? 1 : resolvedIndex;
    final onSurfaceVariant = context.colorScheme.onSurfaceVariant;
    final selectedForeground = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;
    final isDark = context.isDarkMode;

    return Container(
      padding: EdgeInsets.fromLTRB(4.w, 1.55.h, 4.w, 1.65.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark.withValues(alpha: 0.92) : AppColors.white.withValues(alpha: 0.98),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(
          color: isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.forestGreen.withValues(alpha: 0.10),
        ),
        boxShadow: AppShadows.small(isDark: isDark),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Theme Mode',
                  style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.4.w, vertical: 0.55.h),
                decoration: BoxDecoration(
                  color: selectedForeground.withValues(alpha: isDark ? 0.13 : 0.08),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: selectedForeground.withValues(alpha: 0.16)),
                ),
                child: Text(
                  items[selectedIndex].label,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: selectedForeground,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.15.h),
          LayoutBuilder(
            builder: (context, constraints) {
              const totalHorizontalPadding = 6.0;
              final availableWidth = constraints.maxWidth - totalHorizontalPadding;
              final segmentWidth = availableWidth / items.length;
              return Container(
                height: 6.3.h,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.72) : AppColors.backgroundSoft.withValues(alpha: 0.82),
                  borderRadius: BorderRadius.circular(AppRadius.circular),
                  border: Border.all(
                    color: isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.forestGreen.withValues(alpha: 0.09),
                  ),
                ),
                child: Stack(
                  children: [
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 240),
                      curve: Curves.easeOutCubic,
                      left: selectedIndex.toDouble() * segmentWidth,
                      top: 0,
                      bottom: 0,
                      width: segmentWidth,
                      child: Container(
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.forestGreen.withValues(alpha: 0.40) : AppColors.white.withValues(alpha: 0.96),
                          borderRadius: BorderRadius.circular(AppRadius.circular),
                          border: Border.all(
                            color: isDark ? AppColors.mintSoft.withValues(alpha: 0.34) : AppColors.mintSoft.withValues(alpha: 0.32),
                          ),
                          boxShadow: AppShadows.small(isDark: isDark),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: Row(
                        children: items.map((item) {
                          final selected = item.mode == mode;
                          return Expanded(
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(AppRadius.circular),
                                onTap: () => onChanged(item.mode),
                                child: Center(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 1.4.w),
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            item.icon,
                                            size: 15.5.sp,
                                            color: selected ? selectedForeground : onSurfaceVariant,
                                          ),
                                          SizedBox(width: 1.2.w),
                                          Text(
                                            item.label,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: context.textTheme.labelSmall?.copyWith(
                                              color: selected ? selectedForeground : onSurfaceVariant,
                                              fontWeight: FontWeight.w800,
                                              height: 1,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(growable: false),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SettingsToggleTile extends StatelessWidget {
  const _SettingsToggleTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final iconBackground = context.isDarkMode
        ? AppColors.mintSoft.withValues(alpha: 0.12)
        : AppColors.mintSoft.withValues(alpha: 0.28);
    final iconColor = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark.withValues(alpha: 0.90) : AppColors.white.withValues(alpha: 0.98),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(
          color: isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.forestGreen.withValues(alpha: 0.10),
        ),
        boxShadow: AppShadows.small(isDark: isDark),
      ),
      child: Row(
        children: [
          Container(
            width: 11.5.w,
            height: 11.5.w,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: iconColor.withValues(alpha: 0.12)),
            ),
            child: Icon(icon, color: iconColor, size: 18.sp),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                SizedBox(height: 0.25.h),
                Text(
                  subtitle,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: AppColors.white,
            activeTrackColor: AppColors.accent,
            inactiveThumbColor: AppColors.white,
            inactiveTrackColor: context.isDarkMode ? AppColors.borderDark : AppColors.borderLight,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _SettingsFontSizeTile extends StatelessWidget {
  const _SettingsFontSizeTile({
    required this.fontScale,
    required this.onChanged,
  });

  final double fontScale;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    return Container(
      padding: EdgeInsets.fromLTRB(4.w, 1.6.h, 4.w, 1.35.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark.withValues(alpha: 0.90) : AppColors.white.withValues(alpha: 0.98),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(
          color: isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.forestGreen.withValues(alpha: 0.10),
        ),
        boxShadow: AppShadows.small(isDark: isDark),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 10.2.w,
                height: 10.2.w,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: isDark ? 0.12 : 0.08),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: accent.withValues(alpha: 0.12)),
                ),
                child: Icon(Icons.format_size_rounded, color: accent, size: 16.sp),
              ),
              SizedBox(width: 2.8.w),
              Expanded(
                child: Text(
                  'Font Size',
                  style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                ),
              ),
              Text(
                '${(fontScale * 100).round()}%',
                style: context.textTheme.labelMedium?.copyWith(
                  color: accent,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          SizedBox(height: 1.15.h),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.forestGreen,
              inactiveTrackColor: isDark ? AppColors.borderDark : AppColors.borderLight,
              thumbColor: AppColors.mintSoft,
              overlayColor: AppColors.mintSoft.withValues(alpha: 0.14),
              trackHeight: 0.42.h,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
            ),
            child: Slider(
              min: 0.9,
              max: 1.12,
              divisions: 11,
              value: fontScale,
              onChanged: onChanged,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _SettingsScaleLabel('Small'),
              _SettingsScaleLabel('Default'),
              _SettingsScaleLabel('Large'),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsScaleLabel extends StatelessWidget {
  const _SettingsScaleLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: context.textTheme.labelSmall?.copyWith(
        color: context.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _SettingsSupportSection extends StatelessWidget {
  const _SettingsSupportSection({required this.items});

  final List<String> items;

  IconData _iconFor(String item) {
    switch (item) {
      case 'About':
        return Icons.info_outline_rounded;
      case 'Privacy':
        return Icons.privacy_tip_outlined;
      case 'Terms':
        return Icons.description_outlined;
      case 'Rate App':
        return Icons.star_outline_rounded;
      case 'Share App':
        return Icons.share_outlined;
      case 'Feedback':
        return Icons.forum_outlined;
      default:
        return Icons.chevron_right_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final iconBackground = context.isDarkMode
        ? AppColors.mintSoft.withValues(alpha: 0.12)
        : AppColors.mintSoft.withValues(alpha: 0.24);
    final iconColor = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;

    return AppGlassCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: List.generate(items.length, (index) {
          final item = items[index];
          return Column(
            children: [
              InkWell(
                onTap: () => AppUiActions.showMessage(context, '$item coming soon'),
                borderRadius: index == 0 || index == items.length - 1
                    ? BorderRadius.vertical(
                        top: index == 0 ? Radius.circular(AppRadius.lg) : Radius.zero,
                        bottom: index == items.length - 1 ? Radius.circular(AppRadius.lg) : Radius.zero,
                      )
                    : null,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.7.h),
                  child: Row(
                    children: [
                      Container(
                        width: 10.w,
                        height: 10.w,
                        decoration: BoxDecoration(
                          color: iconBackground,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _iconFor(item),
                          color: iconColor,
                          size: 17.sp,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Text(
                          item,
                          style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.72),
                        size: 17.sp,
                      ),
                    ],
                  ),
                ),
              ),
              if (index != items.length - 1)
                Divider(
                  height: 1,
                  thickness: 1,
                  color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.05) : AppColors.borderLight.withValues(alpha: 0.65),
                ),
            ],
          );
        }),
      ),
    );
  }
}

class _SettingsDataChip extends StatelessWidget {
  const _SettingsDataChip({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.4.w, vertical: 0.95.h),
      decoration: BoxDecoration(
        color: AppColors.mintSoft.withValues(alpha: context.isDarkMode ? 0.14 : 0.24),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: AppColors.forestGreen.withValues(alpha: 0.08),
        ),
      ),
      child: RichText(
        text: TextSpan(
          style: context.textTheme.labelMedium,
          children: [
            TextSpan(
              text: '$value ',
              style: context.textTheme.labelMedium?.copyWith(
                color: AppColors.forestGreen,
                fontWeight: FontWeight.w700,
              ),
            ),
            TextSpan(
              text: label,
              style: context.textTheme.labelMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

