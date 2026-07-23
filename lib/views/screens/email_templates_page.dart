import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/helpers/app_ui_actions.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/routes/app_routes.dart';
import '../../data/repositories/app_repository.dart';
import '../../models/app_entity_models.dart';
import '../../viewmodels/feature_viewmodels.dart';
import '../../viewmodels/theme_viewmodel.dart';
import '../../widgets/app_widgets.dart';

class EmailTemplatesPage extends StatelessWidget {
  const EmailTemplatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EmailTemplatesViewModel(context.read<AppRepository>()),
      child: Consumer<EmailTemplatesViewModel>(
        builder: (context, vm, _) {
          final repository = context.watch<AppRepository>();
          return AppPageScaffold(
            title: 'Template Library',
            subtitle: 'Search and filter polished email templates',
            showAppBarDivider: false,
            extendBehindAppBar: false,
            usePremiumGreenAppBar: true,
            showPremiumAppBarAccent: false,
            showPremiumAppBarGlows: true,
            premiumAppBarIcon: Icons.layers_rounded,
            premiumAppBarIconSize: 18.5.sp,
            appBarBottomHeight: 5.8.h,
            appBarBottom: Padding(
              padding: EdgeInsets.fromLTRB(4.w, 0, 4.w, 1.35.h),
              child: _TemplateSearchField(
                onChanged: vm.updateSearch,
                onGreenAppBar: true,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 3.2.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: vm.categories.length,
                    separatorBuilder: (_, __) => SizedBox(width: 1.w),
                    itemBuilder: (_, index) {
                      final category = vm.categories[index];
                      return _TemplateCategoryChip(
                        label: category,
                        selected: category == vm.selectedCategory,
                        onTap: () => vm.setCategory(category),
                      );
                    },
                  ),
                ),
                SizedBox(height: 1.8.h),
                if (vm.templates.isEmpty)
                  const AppEmptyState(
                    title: 'No templates found',
                    subtitle: 'Try a different category or search term.',
                    icon: Icons.layers_rounded,
                  )
                else
                  ...vm.templates.map((template) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 1.4.h),
                      child: _TemplateLibraryCard(
                        template: template,
                        isFavorite: repository.isTemplateFavorite(template),
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.emailGenerator,
                          arguments: repository.buildTemplateDraft(template),
                        ),
                        onFavorite: () => repository.toggleTemplateFavorite(template),
                      ),
                    );
                  }),
                SizedBox(height: 9.h),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TemplateSearchField extends StatelessWidget {
  const _TemplateSearchField({
    required this.onChanged,
    this.onGreenAppBar = false,
  });

  final ValueChanged<String> onChanged;
  final bool onGreenAppBar;

  @override
  Widget build(BuildContext context) {
    if (onGreenAppBar) {
      return Container(
        height: 5.5.h,
        padding: EdgeInsets.symmetric(horizontal: 0.8.w),
        decoration: const BoxDecoration(),
        child: AppSearchBar(
          hintText: 'Search templates...',
          onChanged: onChanged,
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: context.isDarkMode
            ? AppColors.cardDark.withValues(alpha: 0.84)
            : AppColors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.isDarkMode
              ? AppColors.white.withValues(alpha: 0.06)
              : AppColors.borderLight.withValues(alpha: 0.82),
        ),
        boxShadow: AppShadows.small(isDark: context.isDarkMode),
      ),
      child: AppSearchBar(
        hintText: 'Search templates',
        onChanged: onChanged,
      ),
    );
  }
}

class _TemplateCategoryChip extends StatelessWidget {
  const _TemplateCategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final background = selected
        ? AppColors.forestGreen
        : (isDark ? AppColors.cardDark.withValues(alpha: 0.86) : AppColors.white.withValues(alpha: 0.96));
    final color = selected ? AppColors.white : (isDark ? AppColors.mintSoft : AppColors.forestGreen);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.9.h),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: selected
                  ? AppColors.forestGreen
                  : (isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.forestGreen.withValues(alpha: 0.10)),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                Icon(Icons.check_rounded, color: color, size: 13.sp),
                SizedBox(width: 1.w),
              ],
              Text(
                label,
                style: context.textTheme.labelMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TemplateLibraryCard extends StatelessWidget {
  const _TemplateLibraryCard({
    required this.template,
    required this.isFavorite,
    required this.onTap,
    required this.onFavorite,
  });

  final TemplateModel template;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    final cardColor = isDark ? AppColors.cardDark.withValues(alpha: 0.92) : AppColors.white.withValues(alpha: 0.98);
    final borderColor = isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.forestGreen.withValues(alpha: 0.11);
    final mutedText = context.colorScheme.onSurfaceVariant;
    final categoryColor = _templateCategoryColor(template.category, isDark);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: Container(
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(AppRadius.xl),
              border: Border.all(color: borderColor),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.08 : 0.035),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 1.2.w,
                    decoration: BoxDecoration(
                      color: categoryColor.withValues(alpha: isDark ? 0.72 : 0.82),
                    ),
                  ),
                ),
                Positioned(
                  right: -9.w,
                  top: -5.h,
                  child: IgnorePointer(
                    child: Container(
                      width: 25.w,
                      height: 25.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: accent.withValues(alpha: isDark ? 0.055 : 0.045),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(4.4.w, 1.55.h, 3.4.w, 1.45.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 13.2.w,
                            height: 13.2.w,
                            decoration: BoxDecoration(
                              color: categoryColor.withValues(alpha: isDark ? 0.15 : 0.11),
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                              border: Border.all(color: categoryColor.withValues(alpha: 0.16)),
                            ),
                            child: Icon(template.icon, color: categoryColor, size: 18.sp),
                          ),
                          SizedBox(width: 3.4.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    _TemplateLibraryTag(label: template.category, color: categoryColor),
                                    const Spacer(),
                                    _TemplateFavoriteButton(
                                      isFavorite: isFavorite,
                                      onTap: onFavorite,
                                      compact: true,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 0.8.h),
                                Text(
                                  template.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    height: 1.08,
                                  ),
                                ),
                                SizedBox(height: 0.45.h),
                                Text(
                                  template.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.textTheme.bodySmall?.copyWith(
                                    color: mutedText,
                                    height: 1.32,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 1.15.h),
                      Container(
                        padding: EdgeInsets.fromLTRB(2.8.w, 0.9.h, 2.4.w, 0.9.h),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.46) : AppColors.backgroundSoft.withValues(alpha: 0.78),
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          border: Border.all(color: borderColor.withValues(alpha: 0.72)),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 7.2.w,
                              height: 7.2.w,
                              decoration: BoxDecoration(
                                color: categoryColor.withValues(alpha: isDark ? 0.14 : 0.10),
                                borderRadius: BorderRadius.circular(AppRadius.md),
                              ),
                              child: Icon(Icons.edit_note_rounded, color: categoryColor, size: 14.5.sp),
                            ),
                            SizedBox(width: 2.2.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Ready to personalize',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.textTheme.labelMedium?.copyWith(
                                      color: context.colorScheme.onSurface,
                                      fontWeight: FontWeight.w800,
                                      height: 1,
                                    ),
                                  ),
                                  SizedBox(height: 0.15.h),
                                  Text(
                                    'Tap to generate a custom draft',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.textTheme.labelSmall?.copyWith(
                                      color: mutedText,
                                      fontWeight: FontWeight.w600,
                                      height: 1,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 2.w),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 2.6.w, vertical: 0.72.h),
                              decoration: BoxDecoration(
                                color: categoryColor,
                                borderRadius: BorderRadius.circular(AppRadius.pill),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Open',
                                    style: context.textTheme.labelSmall?.copyWith(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  SizedBox(width: 0.8.w),
                                  Icon(Icons.arrow_forward_rounded, color: AppColors.white, size: 12.5.sp),
                                ],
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
          ),
        ),
      ),
    );
  }
}

class _TemplateFavoriteButton extends StatelessWidget {
  const _TemplateFavoriteButton({
    required this.isFavorite,
    required this.onTap,
    this.compact = false,
  });

  final bool isFavorite;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isFavorite
        ? AppColors.forestGreen
        : (context.isDarkMode
            ? AppColors.mintSoft.withValues(alpha: 0.14)
            : AppColors.mintSoft.withValues(alpha: 0.22));
    final iconColor = isFavorite
        ? AppColors.white
        : (context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: Container(
          width: compact ? 6.8.w : 12.5.w,
          height: compact ? 6.8.w : 12.5.w,
          decoration: BoxDecoration(
            color: backgroundColor,
            shape: BoxShape.circle,
            border: Border.all(
              color: isFavorite
                  ? AppColors.forestGreen
                  : (context.isDarkMode
                      ? AppColors.mintSoft.withValues(alpha: 0.18)
                      : AppColors.mintSoft.withValues(alpha: 0.28)),
            ),
          ),
          child: Icon(
            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            color: iconColor,
            size: compact ? 16.5.sp : 18.sp,
          ),
        ),
      ),
    );
  }
}

class _TemplateLibraryTag extends StatelessWidget {
  const _TemplateLibraryTag({
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.4.w, vertical: 0.55.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: context.isDarkMode ? 0.14 : 0.09),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: color.withValues(alpha: 0.16)),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

Color _templateCategoryColor(String category, bool isDark) {
  final baseColor = switch (category) {
    'Business' => AppColors.forestGreen,
    'Career' => AppColors.info,
    'Marketing' => AppColors.accent,
    'Personal' => AppColors.warning,
    'Seasonal' => AppColors.premium,
    _ => AppColors.forestGreen,
  };
  if (!isDark) return baseColor;
  return category == 'Personal' || category == 'Seasonal' ? AppColors.warningSoft : AppColors.mintSoft;
}

