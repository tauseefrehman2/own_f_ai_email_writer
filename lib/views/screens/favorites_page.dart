import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/routes/app_routes.dart';
import '../../core/extensions/context_extensions.dart';
import '../../data/repositories/app_repository.dart';
import '../../models/app_nav_item.dart';
import '../../viewmodels/app_shell_viewmodel.dart';
import '../../widgets/app_widgets.dart';
import '../screens/ai_tools_page.dart';
import '../screens/email_templates_page.dart';
import '../screens/history_page.dart';
import '../screens/home_page.dart';

class FavoritesPageContent extends StatelessWidget {
  const FavoritesPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = context.watch<AppRepository>();
    final favoriteTools = repository.aiTools.where(repository.isToolFavorite).toList(growable: false);
    final favoriteDrafts = repository.recentDrafts.where(repository.isDraftFavorite).toList(growable: false);
    final favoriteTemplates = repository.favoriteTemplates;

    return AppPageScaffold(
      title: 'Favorites',
      subtitle: 'Your saved templates, tools, and drafts',
      showAppBarDivider: false,
      extendBehindAppBar: false,
      usePremiumGreenAppBar: true,
      showPremiumAppBarAccent: false,
      showPremiumAppBarGlows: false,
      premiumAppBarIcon: Icons.favorite_rounded,
      premiumAppBarIconSize: 18.5.sp,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _FavoritesOverviewStrip(
            templateCount: favoriteTemplates.length,
            toolCount: favoriteTools.length,
            draftCount: favoriteDrafts.length,
          ),
          SizedBox(height: 2.h),
          _FavoritesSectionHeader(
            title: 'Favorite Templates',
            icon: Icons.layers_rounded,
            count: favoriteTemplates.length,
          ),
          SizedBox(height: 1.2.h),
          if (favoriteTemplates.isEmpty)
            const AppEmptyState(
              title: 'No favorite templates',
              subtitle: 'Save templates to view them here.',
              icon: Icons.favorite_border_rounded,
            )
          else
            ...favoriteTemplates.map(
              (template) => Padding(
                padding: EdgeInsets.only(bottom: 1.2.h),
                child: _FavoriteEntityCard(
                  icon: template.icon,
                  title: template.title,
                  subtitle: template.description,
                  tag: template.category,
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.emailGenerator,
                    arguments: repository.buildTemplateDraft(template),
                  ),
                  onFavorite: () => repository.toggleTemplateFavorite(template),
                ),
              ),
            ),
          SizedBox(height: 1.6.h),
          _FavoritesSectionHeader(
            title: 'Favorite Tools',
            icon: Icons.auto_fix_high_rounded,
            count: favoriteTools.length,
          ),
          SizedBox(height: 1.2.h),
          if (favoriteTools.isEmpty)
            const AppEmptyState(
              title: 'No favorite tools',
              subtitle: 'Heart an AI tool to keep it here.',
              icon: Icons.auto_fix_high_rounded,
            )
          else
            ...favoriteTools.map(
              (tool) => Padding(
                padding: EdgeInsets.only(bottom: 1.2.h),
                child: _FavoriteEntityCard(
                  icon: tool.icon,
                  title: tool.title,
                  subtitle: tool.description,
                  tag: 'AI Tool',
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.toolDetail,
                    arguments: tool.title,
                  ),
                  onFavorite: () => repository.toggleToolFavorite(tool),
                ),
              ),
            ),
          SizedBox(height: 1.6.h),
          _FavoritesSectionHeader(
            title: 'Favorite Drafts',
            icon: Icons.note_alt_outlined,
            count: favoriteDrafts.length,
          ),
          SizedBox(height: 1.2.h),
          if (favoriteDrafts.isEmpty)
            const AppEmptyState(
              title: 'No favorite drafts',
              subtitle: 'Mark drafts as favorite to keep them here.',
              icon: Icons.note_alt_outlined,
            )
          else
            ...favoriteDrafts.map(
              (draft) => Padding(
                padding: EdgeInsets.only(bottom: 1.2.h),
                child: _FavoriteEntityCard(
                  icon: Icons.mail_outline_rounded,
                  title: draft.subject,
                  subtitle: draft.preview,
                  tag: draft.recipient,
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.emailGenerator,
                    arguments: draft,
                  ),
                  onFavorite: () => repository.toggleDraftFavorite(draft),
                ),
              ),
            ),
          SizedBox(height: 12.h),
        ],
      ),
    );
  }
}

class _FavoritesOverviewStrip extends StatelessWidget {
  const _FavoritesOverviewStrip({
    required this.templateCount,
    required this.toolCount,
    required this.draftCount,
  });

  final int templateCount;
  final int toolCount;
  final int draftCount;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    final total = templateCount + toolCount + draftCount;
    return Container(
      padding: EdgeInsets.fromLTRB(4.w, 1.8.h, 4.w, 1.6.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark.withValues(alpha: 0.88) : AppColors.white.withValues(alpha: 0.96),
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
                width: 11.w,
                height: 11.w,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: isDark ? 0.13 : 0.10),
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(color: accent.withValues(alpha: 0.14)),
                ),
                child: Icon(Icons.favorite_rounded, color: accent, size: 17.sp),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Saved Library',
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                        height: 1.05,
                      ),
                    ),
                    SizedBox(height: 0.35.h),
                    Text(
                      'Everything you bookmarked, ready to reuse.',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.75.h),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: isDark ? 0.14 : 0.09),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: accent.withValues(alpha: 0.18)),
                ),
                child: Text(
                  '$total saved',
                  style: context.textTheme.labelMedium?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.5.h),
          Row(
            children: [
              Expanded(child: _FavoriteStatMini(label: 'Templates', value: templateCount, icon: Icons.layers_rounded)),
              SizedBox(width: 2.w),
              Expanded(child: _FavoriteStatMini(label: 'Tools', value: toolCount, icon: Icons.auto_fix_high_rounded)),
              SizedBox(width: 2.w),
              Expanded(child: _FavoriteStatMini(label: 'Drafts', value: draftCount, icon: Icons.note_alt_rounded)),
            ],
          ),
        ],
      ),
    );
  }
}

class _FavoriteStatMini extends StatelessWidget {
  const _FavoriteStatMini({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final int value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.4.w, vertical: 1.05.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.54) : AppColors.backgroundSoft.withValues(alpha: 0.70),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: accent.withValues(alpha: isDark ? 0.10 : 0.08)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 7.8.w,
            height: 7.8.w,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: isDark ? 0.14 : 0.10),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(icon, color: accent, size: 14.5.sp),
          ),
          SizedBox(width: 1.8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$value',
                  style: context.textTheme.titleSmall?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                ),
                SizedBox(height: 0.2.h),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w800,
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

class _FavoritesSectionHeader extends StatelessWidget {
  const _FavoritesSectionHeader({
    required this.title,
    required this.icon,
    required this.count,
  });

  final String title;
  final IconData icon;
  final int count;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    return Row(
      children: [
        Container(
          width: 8.8.w,
          height: 8.8.w,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: isDark ? 0.10 : 0.08),
            borderRadius: BorderRadius.circular(AppRadius.xs),
          ),
          child: Icon(icon, color: accent, size: 15.5.sp),
        ),
        SizedBox(width: 2.5.w),
        Expanded(
          child: Text(
            title,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 2.4.w, vertical: 0.55.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(color: accent.withValues(alpha: 0.18)),
          ),
          child: Text(
            '$count saved',
            style: context.textTheme.labelSmall?.copyWith(
              color: accent,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

class _FavoriteEntityCard extends StatelessWidget {
  const _FavoriteEntityCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.onTap,
    required this.onFavorite,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String tag;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    final itemAccent = _favoriteAccentFor(tag, isDark);
    final cardColor = isDark ? AppColors.cardDark.withValues(alpha: 0.90) : AppColors.white.withValues(alpha: 0.98);
    final borderColor = isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.forestGreen.withValues(alpha: 0.12);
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
                    color: itemAccent.withValues(alpha: isDark ? 0.72 : 0.82),
                  ),
                ),
                Positioned(
                  right: -7.w,
                  top: -4.2.h,
                  child: IgnorePointer(
                    child: Container(
                      width: 24.w,
                      height: 24.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: itemAccent.withValues(alpha: isDark ? 0.065 : 0.045),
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
                            width: 12.4.w,
                            height: 12.4.w,
                            decoration: BoxDecoration(
                              color: itemAccent.withValues(alpha: isDark ? 0.15 : 0.11),
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                              border: Border.all(color: itemAccent.withValues(alpha: 0.16)),
                            ),
                            child: Icon(icon, color: itemAccent, size: 17.5.sp),
                          ),
                          SizedBox(width: 3.2.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    _FavoriteTag(label: tag, color: itemAccent),
                                    const Spacer(),
                                    _FavoriteRemoveButton(onPressed: onFavorite),
                                  ],
                                ),
                                SizedBox(height: 0.75.h),
                                Text(
                                  title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    height: 1.12,
                                  ),
                                ),
                                SizedBox(height: 0.55.h),
                                Text(
                                  subtitle,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.textTheme.bodySmall?.copyWith(
                                    color: mutedText,
                                    height: 1.34,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 1.25.h),
                      Container(
                        padding: EdgeInsets.fromLTRB(2.8.w, 0.9.h, 2.4.w, 0.9.h),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.45) : AppColors.backgroundSoft.withValues(alpha: 0.74),
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          border: Border.all(color: borderColor.withValues(alpha: 0.72)),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 7.4.w,
                              height: 7.4.w,
                              decoration: BoxDecoration(
                                color: itemAccent.withValues(alpha: isDark ? 0.14 : 0.10),
                                borderRadius: BorderRadius.circular(AppRadius.md),
                              ),
                              child: Icon(Icons.bookmark_added_rounded, color: itemAccent, size: 14.5.sp),
                            ),
                            SizedBox(width: 2.2.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Saved for quick access',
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
                                    'Tap to continue where you left off',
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
                                color: accent,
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
                                  Icon(Icons.arrow_forward_rounded, size: 12.5.sp, color: AppColors.white),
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

class _FavoriteRemoveButton extends StatelessWidget {
  const _FavoriteRemoveButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadius.circular),
        child: Container(
          width: 8.8.w,
          height: 8.8.w,
          decoration: BoxDecoration(
            color: AppColors.error.withValues(alpha: isDark ? 0.16 : 0.10),
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.error.withValues(alpha: 0.20)),
          ),
          child: Icon(Icons.favorite_rounded, color: AppColors.error, size: 17.sp),
        ),
      ),
    );
  }
}

class _FavoriteTag extends StatelessWidget {
  const _FavoriteTag({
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

Color _favoriteAccentFor(String tag, bool isDark) {
  final baseColor = switch (tag) {
    'AI Tool' => AppColors.accent,
    'Business' || 'Marketing' => AppColors.forestGreen,
    'Career' => AppColors.info,
    'Personal' => AppColors.warning,
    'Seasonal' => AppColors.premium,
    _ => AppColors.forestGreen,
  };
  if (!isDark) return baseColor;
  return tag == 'Personal' || tag == 'Seasonal' ? AppColors.warningSoft : AppColors.mintSoft;
}

