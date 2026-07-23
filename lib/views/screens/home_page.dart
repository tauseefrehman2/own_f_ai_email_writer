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

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => const HomePageContent();
}

class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeViewModel(context.read<AppRepository>()),
      child: Consumer<HomeViewModel>(
        builder: (context, vm, _) {
          final repository = context.watch<AppRepository>();
          final visibleActions = const [
            ActionCardModel(
              title: 'Create / Reply Email',
              subtitle: 'Write new emails or polished replies',
              icon: Icons.mark_email_unread_rounded,
              route: AppRoutes.emailGenerator,
              gradientStart: AppColors.primary,
              gradientEnd: AppColors.accent,
            ),
            ActionCardModel(
              title: 'Create / Reply Message',
              subtitle: 'Generate client and chat responses',
              icon: Icons.chat_bubble_outline_rounded,
              route: AppRoutes.aiCommunicationGenerator,
              gradientStart: AppColors.primary,
              gradientEnd: AppColors.accent,
            ),
            ActionCardModel(
              title: 'AI Tools',
              subtitle: 'Open writing utilities and refiners',
              icon: Icons.auto_fix_high_rounded,
              route: AppRoutes.aiTools,
              gradientStart: AppColors.primary,
              gradientEnd: AppColors.accent,
            ),
            ActionCardModel(
              title: 'Templates',
              subtitle: 'Use ready-made professional formats',
              icon: Icons.layers_rounded,
              route: AppRoutes.emailTemplates,
              gradientStart: AppColors.primary,
              gradientEnd: AppColors.accent,
            ),
          ];
          return AppPageScaffold(
            title: AppStrings.appName,
            subtitle: 'Smart writing command center',
            showAppBarDivider: false,
            extendBehindAppBar: false,
            usePremiumGreenAppBar: true,
            actions: [
              _HeaderIconButton(
                icon: Icons.notifications_none_rounded,
                onTap: () => AppUiActions.showMessage(context, 'Notifications coming soon'),
                isOnGreen: true,
              ),
              SizedBox(width: 2.2.w),
              const _HomeSettingsButton(isOnGreen: true),
              SizedBox(width: 4.w),
            ],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _HomeFocusPanel(),
                SizedBox(height: 1.5.h),
                _QuickActionSection(actions: visibleActions),
                SizedBox(height: 1.6.h),
                _ExecutiveHeroPanel(
                  draftCount: vm.recentDrafts.length,
                  templateCount: repository.favoriteTemplates.length,
                  promptCount: vm.recentPrompts.length,
                ),
                SizedBox(height: 9.6.h),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HomeFocusPanel extends StatelessWidget {
  const _HomeFocusPanel();

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.8.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark.withValues(alpha: 0.92) : AppColors.forestGreen,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: isDark ? AppColors.mintSoft.withValues(alpha: 0.12) : AppColors.forestGreen.withValues(alpha: 0.18),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.10 : 0.06),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI writing workspace',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: AppColors.mintSoft,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 0.45.h),
                Text(
                  'Create, refine, and reuse your best messages faster.',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    height: 1.18,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 4.w),
          Container(
            width: 14.w,
            height: 14.w,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: isDark ? 0.08 : 0.12),
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: AppColors.white.withValues(alpha: 0.12)),
            ),
            child: const Icon(Icons.auto_awesome_rounded, color: AppColors.mintSoft),
          ),
        ],
      ),
    );
  }
}

class _QuickActionSection extends StatelessWidget {
  const _QuickActionSection({required this.actions});

  final List<ActionCardModel> actions;

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      title: 'Quick Actions',
      subtitle: 'Everything important, visible at a glance',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final itemWidth = (constraints.maxWidth - 2.8.w) / 2;
          return Wrap(
            spacing: 2.8.w,
            runSpacing: 1.4.h,
            children: actions.map((item) {
              return SizedBox(
                width: itemWidth,
                height: 17.4.h,
                child: _QuickActionGridCard(
                  model: item,
                  onTap: () => Navigator.pushNamed(context, item.route),
                ),
              );
            }).toList(growable: false),
          );
        },
      ),
    );
  }
}

class _HomeSettingsButton extends StatelessWidget {
  const _HomeSettingsButton({this.isOnGreen = false});

  final bool isOnGreen;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isOnGreen
        ? AppColors.white.withValues(alpha: 0.14)
        : (context.isDarkMode
            ? AppColors.mintSoft.withValues(alpha: 0.16)
            : AppColors.forestGreen.withValues(alpha: 0.12));
    final borderColor = isOnGreen
        ? AppColors.white.withValues(alpha: 0.16)
        : (context.isDarkMode
            ? AppColors.mintSoft.withValues(alpha: 0.22)
            : AppColors.forestGreen.withValues(alpha: 0.14));
    final iconColor = isOnGreen ? AppColors.mintSoft : (context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, AppRoutes.settings),
        borderRadius: BorderRadius.circular(AppRadius.circular),
        child: Container(
          width: 11.w,
          height: 11.w,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(AppRadius.circular),
            border: Border.all(color: borderColor),
          ),
          child: Icon(
            Icons.settings,
            color: iconColor,
            size: 19.sp,
          ),
        ),
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.onTap,
    this.isOnGreen = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool isOnGreen;

  @override
  Widget build(BuildContext context) {
    final iconColor = isOnGreen ? AppColors.mintSoft : (context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.circular),
        child: Container(
          width: 11.w,
          height: 11.w,
          decoration: BoxDecoration(
            color: isOnGreen
                ? AppColors.white.withValues(alpha: 0.14)
                : (context.isDarkMode ? AppColors.cardDark.withValues(alpha: 0.86) : AppColors.white.withValues(alpha: 0.95)),
            borderRadius: BorderRadius.circular(AppRadius.circular),
            border: Border.all(
              color: isOnGreen
                  ? AppColors.white.withValues(alpha: 0.16)
                  : (context.isDarkMode ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight),
            ),
          ),
          child: Icon(icon, color: iconColor, size: 19.sp),
        ),
      ),
    );
  }
}

class _ExecutiveHeroPanel extends StatelessWidget {
  const _ExecutiveHeroPanel({
    required this.draftCount,
    required this.templateCount,
    required this.promptCount,
  });

  final int draftCount;
  final int templateCount;
  final int promptCount;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final panelBackground = isDark ? AppColors.cardDark.withValues(alpha: 0.92) : AppColors.white.withValues(alpha: 0.97);
    final panelBorder = isDark
        ? AppColors.mintSoft.withValues(alpha: 0.10)
        : AppColors.forestGreen.withValues(alpha: 0.12);
    final total = draftCount + templateCount + promptCount;

    return Container(
      padding: EdgeInsets.fromLTRB(4.w, 1.9.h, 4.w, 1.8.h),
      decoration: BoxDecoration(
        color: panelBackground,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: panelBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.07 : 0.035),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Workspace Overview',
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
              color: context.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 0.45.h),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Saved progress and writing activity',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    height: 1.3,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.4.w, vertical: 0.55.h),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.mintSoft.withValues(alpha: 0.12) : AppColors.lightGreen.withValues(alpha: 0.58),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  '$total total',
                  style: context.textTheme.labelSmall?.copyWith(
                    color: isDark ? AppColors.mintSoft : AppColors.forestGreen,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.6.h),
          Row(
            children: [
              Expanded(
                child: _OverviewMetricTile(
                  value: '$draftCount',
                  label: 'Drafts',
                  icon: Icons.edit_note_rounded,
                ),
              ),
              SizedBox(width: 2.2.w),
              Expanded(
                child: _OverviewMetricTile(
                  value: '$templateCount',
                  label: 'Favorites',
                  icon: Icons.favorite_rounded,
                ),
              ),
              SizedBox(width: 2.2.w),
              Expanded(
                child: _OverviewMetricTile(
                  value: '$promptCount',
                  label: 'Prompts',
                  icon: Icons.bolt_rounded,
                ),
              ),
            ],
          ),
          SizedBox(height: 1.5.h),
          _OverviewProgressRow(
            label: 'Draft library',
            value: draftCount,
            maxValue: total == 0 ? 1 : total,
            icon: Icons.folder_copy_rounded,
          ),
          SizedBox(height: 1.h),
          _OverviewProgressRow(
            label: 'Favorite templates',
            value: templateCount,
            maxValue: total == 0 ? 1 : total,
            icon: Icons.bookmark_rounded,
          ),
          SizedBox(height: 1.h),
          _OverviewProgressRow(
            label: 'Prompt activity',
            value: promptCount,
            maxValue: total == 0 ? 1 : total,
            icon: Icons.trending_up_rounded,
          ),
        ],
      ),
    );
  }
}

class _OverviewMetricTile extends StatelessWidget {
  const _OverviewMetricTile({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.4.w, vertical: 1.15.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.72) : AppColors.backgroundSoft.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: isDark ? AppColors.mintSoft.withValues(alpha: 0.10) : AppColors.forestGreen.withValues(alpha: 0.10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 8.6.w,
            height: 8.6.w,
            decoration: BoxDecoration(
              color: isDark ? AppColors.mintSoft.withValues(alpha: 0.13) : AppColors.lightGreen.withValues(alpha: 0.62),
              borderRadius: BorderRadius.circular(AppRadius.xs),
            ),
            child: Icon(
              icon,
              color: isDark ? AppColors.mintSoft : AppColors.forestGreen,
              size: 15.sp,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.titleLarge?.copyWith(
              color: isDark ? AppColors.white : AppColors.forestGreen,
              fontWeight: FontWeight.w800,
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

class _OverviewProgressRow extends StatelessWidget {
  const _OverviewProgressRow({
    required this.label,
    required this.value,
    required this.maxValue,
    required this.icon,
  });

  final String label;
  final int value;
  final int maxValue;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final progress = (value / maxValue).clamp(0.08, 1.0).toDouble();

    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.54) : AppColors.backgroundSoft.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          Container(
            width: 8.4.w,
            height: 8.4.w,
            decoration: BoxDecoration(
              color: isDark ? AppColors.mintSoft.withValues(alpha: 0.11) : AppColors.lightGreen.withValues(alpha: 0.56),
              borderRadius: BorderRadius.circular(AppRadius.xs),
            ),
            child: Icon(
              icon,
              color: isDark ? AppColors.mintSoft : AppColors.forestGreen,
              size: 14.5.sp,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.labelMedium?.copyWith(
                          color: context.colorScheme.onSurface,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      '$value',
                      style: context.textTheme.labelMedium?.copyWith(
                        color: isDark ? AppColors.mintSoft : AppColors.forestGreen,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 0.8.h),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  child: Stack(
                    children: [
                      Container(
                        height: 0.55.h,
                        color: isDark ? AppColors.white.withValues(alpha: 0.08) : AppColors.forestGreen.withValues(alpha: 0.08),
                      ),
                      FractionallySizedBox(
                        widthFactor: progress,
                        child: Container(
                          height: 0.55.h,
                          color: isDark ? AppColors.mintSoft : AppColors.forestGreen,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionShell extends StatelessWidget {
  const _SectionShell({
    required this.title,
    required this.subtitle,
    required this.child,
    this.action,
  });

  final String title;
  final String subtitle;
  final Widget child;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: context.isDarkMode ? 0.05 : 0.025),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: AppGlassCard(
          padding: EdgeInsets.all(4.2.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              AppSectionHeader(
                title: title,
                subtitle: subtitle,
                action: action,
              ),
              SizedBox(height: 1.4.h),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionGridCard extends StatelessWidget {
  const _QuickActionGridCard({
    required this.model,
    required this.onTap,
  });

  final ActionCardModel model;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _MinimalQuickActionCard(
      model: model,
      onTap: onTap,
    );
  }
}

String _homeActionAsset(String title) {
  if (title.contains('Message')) return 'assets/icons/home_message.svg';
  if (title.contains('Tools')) return 'assets/icons/home_tools.svg';
  if (title.contains('Templates')) return 'assets/icons/home_templates.svg';
  return 'assets/icons/home_email.svg';
}

class _MinimalQuickActionCard extends StatelessWidget {
  const _MinimalQuickActionCard({
    required this.model,
    required this.onTap,
  });

  final ActionCardModel model;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final cardBackground = isDark
        ? AppColors.cardDark.withValues(alpha: 0.96)
        : AppColors.white.withValues(alpha: 0.97);
    final accentBackground = isDark ? AppColors.surfaceDark.withValues(alpha: 0.82) : AppColors.backgroundSoft;
    final cardBorder = isDark ? AppColors.mintSoft.withValues(alpha: 0.14) : AppColors.forestGreen.withValues(alpha: 0.16);
    final primaryTextColor = context.colorScheme.onSurface;
    final secondaryTextColor = context.colorScheme.onSurfaceVariant;
    final arrowColor = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    final indicatorColor = isDark
        ? AppColors.mintSoft.withValues(alpha: 0.58)
        : AppColors.forestGreen.withValues(alpha: 0.28);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.xs),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.25.h),
          decoration: BoxDecoration(
            color: cardBackground,
            borderRadius: BorderRadius.circular(AppRadius.xs),
            border: Border.all(color: cardBorder),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.05 : 0.02),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 11.5.w,
                    height: 11.5.w,
                    decoration: BoxDecoration(
                      color: accentBackground,
                      borderRadius: BorderRadius.circular(AppRadius.xs),
                      border: Border.all(color: cardBorder),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(1.8.w),
                      child: SvgPicture.asset(
                        _homeActionAsset(model.title),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 7.8.w,
                    height: 7.8.w,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.mintSoft.withValues(alpha: 0.08) : AppColors.lightGreen.withValues(alpha: 0.34),
                      borderRadius: BorderRadius.circular(AppRadius.xs),
                    ),
                    child: Icon(
                      Icons.arrow_outward_rounded,
                      size: 13.5.sp,
                      color: arrowColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.1.h),
              Text(
                model.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: primaryTextColor,
                  height: 1.16,
                ),
              ),
              SizedBox(height: 0.35.h),
              Expanded(
                child: Text(
                  model.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: secondaryTextColor,
                    height: 1.28,
                  ),
                ),
              ),
              SizedBox(height: 0.8.h),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  height: 0.42.h,
                  width: 12.w,
                  decoration: BoxDecoration(
                    color: indicatorColor,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

