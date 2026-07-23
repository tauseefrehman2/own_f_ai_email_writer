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

class TemplatesPage extends StatelessWidget {
  const TemplatesPage({super.key});

  @override
  Widget build(BuildContext context) => const TemplatesPageContent();
}

class TemplatesPageContent extends StatelessWidget {
  const TemplatesPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TemplatesViewModel(context.read<AppRepository>()),
      child: Consumer<TemplatesViewModel>(
        builder: (context, vm, _) {
          final repository = context.watch<AppRepository>();
          return AppPageScaffold(
            title: 'Templates',
            subtitle: 'Ready-made writing formats',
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
              child: _TemplateSearchPanel(onChanged: vm.updateSearch),
            ),
            actions: [
              _TemplateFilterButton(
                selectedCategory: vm.selectedCategory,
                categories: vm.categories,
                onCategorySelected: vm.selectCategory,
              ),
              SizedBox(width: 4.w),
            ],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: vm.categories.map((category) {
                      return Padding(
                        padding: EdgeInsets.only(right: 2.w),
                        child: _TemplateCategoryChip(
                          label: category,
                          selected: category == vm.selectedCategory,
                          onTap: () => vm.selectCategory(category),
                        ),
                      );
                    }).toList(growable: false),
                  ),
                ),
                SizedBox(height: 1.5.h),
                if (vm.templates.isEmpty)
                  const AppEmptyState(
                    title: 'No templates found',
                    subtitle: 'Try another category or search term.',
                    icon: Icons.layers_rounded,
                  )
                else
                  ListView.separated(
                    itemCount: vm.templates.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    separatorBuilder: (_, __) => SizedBox(height: 1.25.h),
                    itemBuilder: (_, index) {
                      final template = vm.templates[index];
                      return _PremiumTemplateCard(
                        template: template,
                        isFavorite: repository.isTemplateFavorite(template),
                        onFavorite: () => repository.toggleTemplateFavorite(template),
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.emailGenerator,
                          arguments: repository.buildTemplateDraft(template),
                        ),
                      );
                    },
                  ),
                SizedBox(height: 9.h),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TemplateSearchPanel extends StatelessWidget {
  const _TemplateSearchPanel({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 5.35.h,
      padding: EdgeInsets.symmetric(horizontal: 3.2.w),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppRadius.circular),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.18)),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: AppColors.mintSoft, size: 18.sp),
          SizedBox(width: 2.2.w),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              cursorColor: AppColors.mintSoft,
              style: context.textTheme.bodyMedium?.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w700,
              ),
              decoration: InputDecoration(
                hintText: 'Search templates...',
                hintStyle: context.textTheme.bodySmall?.copyWith(
                  color: AppColors.mintSoft.withValues(alpha: 0.86),
                  fontWeight: FontWeight.w700,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TemplateFilterButton extends StatelessWidget {
  const _TemplateFilterButton({
    required this.selectedCategory,
    required this.categories,
    required this.onCategorySelected,
  });

  final String selectedCategory;
  final List<String> categories;
  final ValueChanged<String> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _showTemplateFilterSheet(context, selectedCategory, categories, onCategorySelected),
        borderRadius: BorderRadius.circular(AppRadius.circular),
        child: Container(
          width: 10.5.w,
          height: 10.5.w,
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(AppRadius.circular),
            border: Border.all(
              color: AppColors.white.withValues(alpha: 0.16),
            ),
          ),
          child: Icon(Icons.tune_rounded, color: AppColors.mintSoft, size: 18.sp),
        ),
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
    final textColor = selected ? AppColors.white : (isDark ? AppColors.mintSoft : AppColors.forestGreen);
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
            boxShadow: selected ? AppShadows.small(isDark: isDark) : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                Icon(Icons.check_rounded, color: textColor, size: 13.sp),
                SizedBox(width: 1.w),
              ],
              Text(
                label,
                style: context.textTheme.labelMedium?.copyWith(
                  color: textColor,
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

class _PremiumTemplateCard extends StatelessWidget {
  const _PremiumTemplateCard({
    required this.template,
    required this.isFavorite,
    required this.onFavorite,
    required this.onTap,
  });

  final TemplateModel template;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    final cardColor = isDark ? AppColors.cardDark.withValues(alpha: 0.92) : AppColors.white.withValues(alpha: 0.98);
    final borderColor = isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.forestGreen.withValues(alpha: 0.11);
    final mutedText = context.colorScheme.onSurfaceVariant;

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
                  right: -9.w,
                  top: -5.h,
                  child: IgnorePointer(
                    child: Container(
                      width: 28.w,
                      height: 28.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: accent.withValues(alpha: isDark ? 0.055 : 0.045),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(4.w, 1.65.h, 3.4.w, 1.55.h),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 13.2.w,
                            height: 13.2.w,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: isDark ? 0.13 : 0.10),
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                              border: Border.all(color: accent.withValues(alpha: 0.14)),
                            ),
                            child: Icon(template.icon, color: accent, size: 18.sp),
                          ),
                          SizedBox(width: 3.4.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        template.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: context.textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.w900,
                                          height: 1.08,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 2.w),
                                    _TemplateCardFavoriteButton(
                                      isFavorite: isFavorite,
                                      onPressed: onFavorite,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 0.55.h),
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
                      SizedBox(height: 1.25.h),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 2.8.w, vertical: 0.85.h),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.46) : AppColors.backgroundSoft.withValues(alpha: 0.74),
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          border: Border.all(color: borderColor.withValues(alpha: 0.72)),
                        ),
                        child: Row(
                          children: [
                            _TemplateCategoryTag(label: template.category),
                            SizedBox(width: 2.w),
                            Expanded(
                              child: Text(
                                'Personalize template',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textTheme.labelSmall?.copyWith(
                                  color: mutedText,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Text(
                              'Open',
                              style: context.textTheme.labelSmall?.copyWith(
                                color: accent,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            SizedBox(width: 1.w),
                            Icon(Icons.arrow_forward_rounded, color: accent, size: 13.sp),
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

class _TemplateCardFavoriteButton extends StatelessWidget {
  const _TemplateCardFavoriteButton({
    required this.isFavorite,
    required this.onPressed,
  });

  final bool isFavorite;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadius.circular),
        child: Container(
          width: 8.8.w,
          height: 8.8.w,
          decoration: BoxDecoration(
            color: isFavorite
                ? AppColors.error.withValues(alpha: isDark ? 0.18 : 0.11)
                : accent.withValues(alpha: isDark ? 0.10 : 0.08),
            shape: BoxShape.circle,
            border: Border.all(
              color: isFavorite ? AppColors.error.withValues(alpha: 0.22) : accent.withValues(alpha: 0.14),
            ),
          ),
          child: Icon(
            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            color: isFavorite ? AppColors.error : accent,
            size: 16.5.sp,
          ),
        ),
      ),
    );
  }
}

class _TemplateCategoryTag extends StatelessWidget {
  const _TemplateCategoryTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final accent = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.4.w, vertical: 0.55.h),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: context.isDarkMode ? 0.12 : 0.08),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: accent.withValues(alpha: 0.14)),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.labelSmall?.copyWith(
          color: accent,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

void _showTemplateFilterSheet(
  BuildContext context,
  String selectedCategory,
  List<String> categories,
  ValueChanged<String> onCategorySelected,
) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) {
      return Container(
        padding: EdgeInsets.fromLTRB(5.w, 2.h, 5.w, 3.h),
        decoration: BoxDecoration(
          color: context.isDarkMode ? AppColors.cardDark : AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Filter templates', style: sheetContext.textTheme.titleLarge),
            SizedBox(height: 0.6.h),
            Text(
              'Choose a template category to narrow the library.',
              style: sheetContext.textTheme.bodySmall?.copyWith(
                color: sheetContext.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 1.6.h),
            Wrap(
              spacing: 2.4.w,
              runSpacing: 1.h,
              children: categories.map((category) {
                return _TemplateCategoryChip(
                  label: category,
                  selected: category == selectedCategory,
                  onTap: () {
                    onCategorySelected(category);
                    Navigator.pop(sheetContext);
                  },
                );
              }).toList(growable: false),
            ),
          ],
        ),
      );
    },
  );
}

