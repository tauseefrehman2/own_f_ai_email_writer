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

class AIToolsPage extends StatelessWidget {
  const AIToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AIToolsViewModel(context.read<AppRepository>()),
      child: Consumer<AIToolsViewModel>(
        builder: (context, vm, _) {
          final repository = context.watch<AppRepository>();
          return AppPageScaffold(
            title: 'AI Tools',
            subtitle: 'Specialized assistants for polished writing',
            showAppBarDivider: false,
            extendBehindAppBar: false,
            usePremiumGreenAppBar: true,
            showPremiumAppBarAccent: false,
            showPremiumAppBarGlows: false,
            premiumAppBarIcon: Icons.auto_fix_high_rounded,
            appBarBottomHeight: 4.h,
            appBarBottom: Padding(
              padding: EdgeInsets.fromLTRB(4.w, 0, 4.w, 1.4.h),
              child: _ToolsSearchPanel(onChanged: vm.updateSearch, onGreenAppBar: true),
            ),
            actions: [
              _ToolsFilterButton(
                selectedCategory: vm.selectedCategory,
                categories: vm.categories,
                onCategorySelected: vm.setCategory,
                isOnGreen: true,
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
                        child: _ToolsCategoryChip(
                          label: category,
                          selected: category == vm.selectedCategory,
                          onTap: () => vm.setCategory(category),
                        ),
                      );
                    }).toList(growable: false),
                  ),
                ),
                SizedBox(height: 1.4.h),
                if (vm.tools.isEmpty)
                  const AppEmptyState(
                    title: 'No tools found',
                    subtitle: 'Try another search term for writing utilities.',
                    icon: Icons.auto_fix_high_rounded,
                  )
                else ...[
                  ...vm.groupedTools.entries.where((entry) => entry.value.isNotEmpty).map(
                    (entry) => Padding(
                      padding: EdgeInsets.only(bottom: 2.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _AIToolsSectionHeader(
                            title: entry.key,
                            subtitle: _categorySubtitle(entry.key),
                            icon: _categoryIcon(entry.key),
                            count: entry.value.length,
                          ),
                          SizedBox(height: 1.h),
                          Column(
                            children: entry.value.map((tool) {
                              return Padding(
                                padding: EdgeInsets.only(bottom: 1.2.h),
                                child: _ToolGridCard(
                                  tool: tool,
                                  isFavorite: repository.isToolFavorite(tool),
                                  onFavorite: () => repository.toggleToolFavorite(tool),
                                ),
                              );
                            }).toList(growable: false),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

String _categorySubtitle(String title) {
  switch (title) {
    case 'Email Writing':
      return 'Draft polished outreach and structured business emails';
    case 'Replies & Follow-ups':
      return 'Respond faster with smart replies and scheduling helpers';
    default:
      return 'Refine grammar, tone, and overall writing quality';
  }
}

IconData _categoryIcon(String title) {
  switch (title) {
    case 'Email Writing':
      return Icons.mark_email_read_rounded;
    case 'Replies & Follow-ups':
      return Icons.forum_rounded;
    default:
      return Icons.auto_fix_high_rounded;
  }
}

class _ToolsSearchPanel extends StatelessWidget {
  const _ToolsSearchPanel({
    required this.onChanged,
    this.onGreenAppBar = false,
  });

  final ValueChanged<String> onChanged;
  final bool onGreenAppBar;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Container(
      height: 5.5.h,
      padding: EdgeInsets.symmetric(horizontal: 0.8.w),
      decoration: BoxDecoration(

      ),
      child: AppSearchBar(
        hintText: 'Search for a tool...',
        onChanged: onChanged,
      ),
    );
  }
}
class _ToolsFilterButton extends StatelessWidget {
  const _ToolsFilterButton({
    required this.selectedCategory,
    required this.categories,
    required this.onCategorySelected,
    this.isOnGreen = false,
  });

  final String selectedCategory;
  final List<String> categories;
  final ValueChanged<String> onCategorySelected;
  final bool isOnGreen;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final iconColor = isOnGreen ? AppColors.mintSoft : (isDark ? AppColors.mintSoft : AppColors.forestGreen);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _showToolsFilterSheet(context, selectedCategory, categories, onCategorySelected),
        borderRadius: BorderRadius.circular(AppRadius.circular),
        child: Container(
          width: 10.5.w,
          height: 10.5.w,
          decoration: BoxDecoration(
            color: isOnGreen
                ? AppColors.white.withValues(alpha: 0.14)
                : (isDark ? AppColors.cardDark.withValues(alpha: 0.86) : AppColors.forestGreen.withValues(alpha: 0.10)),
            borderRadius: BorderRadius.circular(AppRadius.circular),
            border: Border.all(
              color: isOnGreen
                  ? AppColors.white.withValues(alpha: 0.16)
                  : (isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.forestGreen.withValues(alpha: 0.12)),
            ),
          ),
          child: Icon(Icons.tune_rounded, color: iconColor, size: 18.sp),
        ),
      ),
    );
  }
}

class _ToolsCategoryChip extends StatelessWidget {
  const _ToolsCategoryChip({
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
            boxShadow: selected ? AppShadows.small(isDark: isDark) : null,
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

void _showToolsFilterSheet(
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
            Text('Filter tools', style: sheetContext.textTheme.titleLarge),
            SizedBox(height: 0.6.h),
            Text(
              'Switch between tool categories',
              style: sheetContext.textTheme.bodySmall?.copyWith(
                color: sheetContext.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 1.6.h),
            Wrap(
              spacing: 2.4.w,
              runSpacing: 1.h,
              children: categories.map((category) {
                return AppChip(
                  label: category,
                  selected: selectedCategory == category,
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

class _AIToolsSectionHeader extends StatelessWidget {
  const _AIToolsSectionHeader({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.count,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final int count;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Padding(
      padding: EdgeInsets.only(left: 0.8.w, right: 0.8.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 8.8.w,
            height: 8.8.w,
            decoration: BoxDecoration(
              color: isDark ? AppColors.mintSoft.withValues(alpha: 0.10) : AppColors.forestGreen.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppRadius.xs),
            ),
            child: Icon(
              icon,
              color: isDark ? AppColors.mintSoft : AppColors.forestGreen,
              size: 16.sp,
            ),
          ),
          SizedBox(width: 2.5.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    height: 1.05,
                  ),
                ),
                SizedBox(height: 0.25.h),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 2.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 2.2.w, vertical: 0.45.h),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.pill),
              border: Border.all(
                color: isDark ? AppColors.mintSoft.withValues(alpha: 0.18) : AppColors.forestGreen.withValues(alpha: 0.16),
              ),
            ),
            child: Text(
              '$count tools',
              style: context.textTheme.labelSmall?.copyWith(
                color: isDark ? AppColors.mintSoft : AppColors.forestGreen,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToolGridCard extends StatelessWidget {
  const _ToolGridCard({
    required this.tool,
    required this.isFavorite,
    required this.onFavorite,
  });

  final TemplateModel tool;
  final bool isFavorite;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final iconColor = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    final iconBg = isDark ? AppColors.mintSoft.withValues(alpha: 0.13) : AppColors.lightGreen.withValues(alpha: 0.62);
    final borderColor = isDark
        ? AppColors.white.withValues(alpha: 0.06)
        : AppColors.forestGreen.withValues(alpha: 0.12);
    final cardColor = isDark ? AppColors.cardDark.withValues(alpha: 0.88) : AppColors.white.withValues(alpha: 0.98);
    final pillColor = isDark ? AppColors.surfaceDark.withValues(alpha: 0.72) : AppColors.backgroundSoft.withValues(alpha: 0.88);
    final accentColor = isDark ? AppColors.mintSoft : AppColors.forestGreen;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, AppRoutes.toolDetail, arguments: tool.title),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: Container(
            decoration: BoxDecoration(
              color: cardColor,
              border: Border.all(color: borderColor),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.08 : 0.035),
                  blurRadius: 18,
                  offset: const Offset(0, 9),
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
                    color: accentColor.withValues(alpha: isDark ? 0.70 : 0.82),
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
                        color: AppColors.forestGreen.withValues(alpha: isDark ? 0.07 : 1),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 1.2.h,
                  right: 2.6.w,
                  child: _ToolFavoriteButton(
                    isFavorite: isFavorite,
                    onPressed: onFavorite,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(4.2.w, 1.7.h, 3.4.w, 1.65.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 13.2.w,
                            height: 13.2.w,
                            decoration: BoxDecoration(
                              color: iconBg,
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                              border: Border.all(
                                color: isDark
                                    ? AppColors.mintSoft.withValues(alpha: 0.14)
                                    : AppColors.forestGreen.withValues(alpha: 0.10),
                              ),
                            ),
                            child: Icon(tool.icon, color: iconColor, size: 18.sp),
                          ),
                          SizedBox(width: 3.2.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Padding(
                                  padding: EdgeInsets.only(right: 10.w),
                                  child: Text(
                                    tool.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w900,
                                      height: 1.1,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 0.55.h),
                                Text(
                                  tool.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.textTheme.bodySmall?.copyWith(
                                    color: context.colorScheme.onSurfaceVariant,
                                    height: 1.34,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 1.35.h),
                      Row(
                        children: [
                          Expanded(
                            child: Wrap(
                              spacing: 1.5.w,
                              runSpacing: 0.6.h,
                              children: [
                                _ToolStatusTag(label: tool.category),
                                if (_isPremiumTool(tool.title)) const _ToolStatusTag(label: 'PRO', premium: true),
                              ],
                            ),
                          ),
                          SizedBox(width: 2.w),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 2.8.w, vertical: 0.78.h),
                            decoration: BoxDecoration(
                              color: pillColor,
                              borderRadius: BorderRadius.circular(AppRadius.pill),
                              border: Border.all(color: borderColor),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Launch',
                                  style: context.textTheme.labelSmall?.copyWith(
                                    color: iconColor,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                SizedBox(width: 1.w),
                                Icon(Icons.north_east_rounded, size: 13.sp, color: iconColor),
                              ],
                            ),
                          ),
                        ],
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

class _ToolFavoriteButton extends StatelessWidget {
  const _ToolFavoriteButton({
    required this.isFavorite,
    required this.onPressed,
  });

  final bool isFavorite;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final color = isFavorite
        ? AppColors.error
        : (isDark ? AppColors.mintSoft.withValues(alpha: 0.88) : AppColors.white);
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
                ? AppColors.error.withValues(alpha: isDark ? 0.16 : 0.10)
                : (isDark ? AppColors.mintSoft.withValues(alpha: 0.08) : AppColors.forestGreen.withValues(alpha: 0.06)),
            shape: BoxShape.circle,
            border: Border.all(
              color: isFavorite
                  ? AppColors.error.withValues(alpha: 1)
                  : (isDark ? AppColors.mintSoft.withValues(alpha: 0.12) : AppColors.white),
            ),
          ),
          child: Icon(
            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            color: color,
            size: 17.sp,
          ),
        ),
      ),
    );
  }
}

bool _isPremiumTool(String title) {
  final lower = title.toLowerCase();
  return lower.contains('rewrite') || lower.contains('improve') || lower.contains('translate');
}

class _ToolStatusTag extends StatelessWidget {
  const _ToolStatusTag({
    required this.label,
    this.premium = false,
  });

  final String label;
  final bool premium;

  @override
  Widget build(BuildContext context) {
    final background = premium
        ? AppColors.mintSoft.withValues(alpha: context.isDarkMode ? 0.16 : 0.28)
        : AppColors.forestGreen.withValues(alpha: context.isDarkMode ? 0.16 : 0.10);
    final textColor = premium
        ? (context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen)
        : (context.isDarkMode ? AppColors.white : AppColors.forestGreen);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.2.w, vertical: 0.35.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: premium
              ? AppColors.mintSoft.withValues(alpha: 0.34)
              : AppColors.forestGreen.withValues(alpha: 0.18),
        ),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.labelSmall?.copyWith(
          color: textColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

