import 'package:flutter/material.dart';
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
          final latestDraft = vm.recentDrafts.isEmpty ? null : vm.recentDrafts.first;
          final visibleTemplates = vm.favoriteTemplates.take(4).toList(growable: false);
          final visiblePrompts = vm.recentPrompts.take(4).toList(growable: false);
          final visibleActions = vm.quickActions.take(6).toList(growable: false);
          return AppPageScaffold(
            title: AppStrings.appName,
            showAppBar: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _HomeTopBar(),
                SizedBox(height: 1.8.h),
                _HomeSearchSurface(onChanged: vm.updateSearch),
                SizedBox(height: 1.8.h),
                _ExecutiveHeroPanel(
                  draftCount: vm.recentDrafts.length,
                  templateCount: repository.favoriteTemplates.length,
                  promptCount: vm.recentPrompts.length,
                ),
                SizedBox(height: 1.6.h),
                // _OverviewStatsStrip(
                //   draftCount: vm.recentDrafts.length,
                //   templateCount: repository.favoriteTemplates.length,
                //   promptCount: vm.recentPrompts.length,
                // ),
                _QuickActionSection(actions: visibleActions),
                SizedBox(height: 1.6.h),
                _SectionShell(
                  title: 'Recent Drafts',
                  subtitle: 'Continue the latest draft instantly',
                  action: TextButton(
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.history),
                    child: const Text('Open history'),
                  ),
                  child: latestDraft == null
                      ? const AppEmptyState(
                          title: 'No recent drafts',
                          subtitle: 'Generate your first email to see drafts here.',
                          icon: Icons.note_alt_rounded,
                        )
                      : _LatestDraftCard(latestDraft),
                ),
                SizedBox(height: 1.6.h),
                _SectionShell(
                  title: 'Favorite Templates',
                  subtitle: 'Saved templates with clean reusable structure',
                  action: AppTag(label: '${repository.favoriteTemplates.length} saved', isPremium: true),
                  child: visibleTemplates.isEmpty
                      ? const AppEmptyState(
                          title: 'No favorite templates',
                          subtitle: 'Tap the star on any template to save it here.',
                          icon: Icons.favorite_border_rounded,
                        )
                      : SizedBox(
                          height: 19.2.h,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (_, index) => _TemplateCard(visibleTemplates[index]),
                            separatorBuilder: (_, __) => SizedBox(width: 3.w),
                            itemCount: visibleTemplates.length,
                          ),
                        ),
                ),
                SizedBox(height: 1.6.h),
                _SectionShell(
                  title: 'Recent Prompts',
                  subtitle: 'Recent AI prompt activity',
                  child: visiblePrompts.isEmpty
                      ? const AppEmptyState(
                          title: 'No prompts yet',
                          subtitle: 'Your past prompt requests will appear here.',
                          icon: Icons.chat_bubble_outline_rounded,
                        )
                      : SizedBox(
                          height: 16.4.h,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: visiblePrompts.length,
                            separatorBuilder: (_, __) => SizedBox(width: 3.w),
                            itemBuilder: (_, index) => _PromptCard(visiblePrompts[index]),
                          ),
                        ),
                ),
              ],
            ),
          );
        },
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
      child: GridView.builder(
        itemCount: actions.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.18,
          mainAxisSpacing: 1.4.h,
          crossAxisSpacing: 2.8.w,
        ),
        itemBuilder: (_, index) {
          final item = actions[index];
          return _QuickActionGridCard(
            model: item,
            onTap: () => Navigator.pushNamed(context, item.route),
          );
        },
      ),
    );
  }
}

class _HomeTopBar extends StatelessWidget {
  const _HomeTopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 13.w,
          height: 13.w,
          decoration: BoxDecoration(
            color: AppColors.forestGreen,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            boxShadow: AppShadows.small(isDark: context.isDarkMode),
          ),
          child: Icon(Icons.auto_awesome_rounded, color: AppColors.mintSoft, size: 18.sp),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Text(
            'AI Email Writer',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        _HeaderIconButton(
          icon: Icons.notifications_none_rounded,
          onTap: () => AppUiActions.showMessage(context, 'Notifications coming soon'),
        ),
        SizedBox(width: 2.2.w),
        Container(
          width: 11.w,
          height: 11.w,
          decoration: BoxDecoration(
            color: AppColors.forestGreen.withValues(alpha: 0.12),
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.forestGreen.withValues(alpha: 0.14),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            'AE',
            style: context.textTheme.labelMedium?.copyWith(
              color: AppColors.forestGreen,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.circular),
        child: Container(
          width: 11.w,
          height: 11.w,
          decoration: BoxDecoration(
            color: context.isDarkMode ? AppColors.cardDark.withValues(alpha: 0.86) : AppColors.white.withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(AppRadius.circular),
            border: Border.all(
              color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight,
            ),
            boxShadow: AppShadows.small(isDark: context.isDarkMode),
          ),
          child: Icon(icon, color: AppColors.forestGreen, size: 17.sp),
        ),
      ),
    );
  }
}

class _HomeSearchSurface extends StatelessWidget {
  const _HomeSearchSurface({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.isDarkMode ? AppColors.cardDark.withValues(alpha: 0.84) : AppColors.backgroundSoft,
        borderRadius: BorderRadius.circular(AppRadius.circular),
        border: Border.all(
          color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight,
        ),
        boxShadow: AppShadows.small(isDark: context.isDarkMode),
      ),
      child: AppSearchBar(
        hintText: 'Search emails, templates, and prompts',
        onChanged: onChanged,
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
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.forestGreen,
            Color(0xFF1F5F28),
            Color(0xFF214D2F),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(
          color: AppColors.white.withValues(alpha: 0.08),
        ),
        boxShadow: AppShadows.floating(isDark: true),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _HeroPremiumTag(label: 'Premium Workspace'),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.8.w, vertical: 0.55.h),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: AppColors.white.withValues(alpha: 0.1)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.auto_awesome_rounded, color: AppColors.white, size: 13.sp),
                    SizedBox(width: 1.w),
                    Text(
                      'AI Ready',
                      style: context.textTheme.labelSmall?.copyWith(color: AppColors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 1.2.h),
          Text(
            'Beautiful email writing for modern work.',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.titleMedium?.copyWith(
              color: AppColors.white,
              height: 1.15,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 0.45.h),
          Text(
            'Create, reuse templates, and revisit history from one clean workspace.',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.bodySmall?.copyWith(
              color: AppColors.white.withValues(alpha: 0.84),
            ),
          ),
          SizedBox(height: 1.35.h),
          Row(
            children: [
              Expanded(
                child: _HeroButton(
                  label: 'Create Email',
                  icon: Icons.edit_note_rounded,
                  filled: true,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.emailGenerator),
                ),
              ),
              SizedBox(width: 2.5.w),
              _HeroButton(
                label: 'History',
                icon: Icons.history_rounded,
                onTap: () => Navigator.pushNamed(context, AppRoutes.history),
              ),
            ],
          ),
          SizedBox(height: 1.3.h),
          Row(
            children: [
              Expanded(
                child: _HeroMetric(value: '$draftCount', label: 'Drafts'),
              ),
              SizedBox(width: 2.5.w),
              Expanded(
                child: _HeroMetric(value: '$templateCount', label: 'Favorites'),
              ),
              SizedBox(width: 2.5.w),
              Expanded(
                child: _HeroMetric(value: '$promptCount', label: 'Prompts'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroPremiumTag extends StatelessWidget {
  const _HeroPremiumTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.8.w, vertical: 0.55.h),
      decoration: BoxDecoration(
        color: AppColors.mintSoft.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: AppColors.mintSoft.withValues(alpha: 0.42),
        ),
      ),
      child: Text(
        label,
        style: context.textTheme.labelSmall?.copyWith(
          color: AppColors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  const _HeroButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.filled = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 3.3.w, vertical: 1.15.h),
          decoration: BoxDecoration(
            color: filled ? AppColors.mintSoft : AppColors.white.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: filled ? AppColors.mintSoft : AppColors.white.withValues(alpha: 0.18),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15.sp, color: filled ? AppColors.forestGreen : AppColors.white),
              SizedBox(width: 1.5.w),
              Text(
                label,
                style: context.textTheme.labelMedium?.copyWith(
                  color: filled ? AppColors.forestGreen : AppColors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class _OverviewStatsStrip extends StatelessWidget {
//   const _OverviewStatsStrip({
//     required this.draftCount,
//     required this.templateCount,
//     required this.promptCount,
//   });
//
//   final int draftCount;
//   final int templateCount;
//   final int promptCount;
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: _PulseCard(
//             icon: Icons.note_alt_outlined,
//             title: 'Drafts',
//             value: '$draftCount',
//             caption: 'Saved',
//           ),
//         ),
//         SizedBox(width: 2.6.w),
//         Expanded(
//           child: _PulseCard(
//             icon: Icons.favorite_border_rounded,
//             title: 'Favorites',
//             value: '$templateCount',
//             caption: 'Templates',
//           ),
//         ),
//         SizedBox(width: 2.6.w),
//         Expanded(
//           child: _PulseCard(
//             icon: Icons.bolt_outlined,
//             title: 'Prompts',
//             value: '$promptCount',
//             caption: 'Recent',
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// class _PulseCard extends StatelessWidget {
//   const _PulseCard({
//     required this.icon,
//     required this.title,
//     required this.value,
//     required this.caption,
//   });
//
//   final IconData icon;
//   final String title;
//   final String value;
//   final String caption;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 3.2.w, vertical: 1.4.h),
//       decoration: BoxDecoration(
//         color: context.isDarkMode ? AppColors.cardDark.withValues(alpha: 0.88) : AppColors.white.withValues(alpha: 0.98),
//         borderRadius: BorderRadius.circular(AppRadius.lg),
//         border: Border.all(
//           color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight,
//         ),
//         boxShadow: AppShadows.small(isDark: context.isDarkMode),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             padding: EdgeInsets.all(2.w),
//             decoration: BoxDecoration(
//               color: AppColors.mintSoft.withValues(alpha: context.isDarkMode ? 0.16 : 0.26),
//               borderRadius: BorderRadius.circular(AppRadius.md),
//             ),
//             child: Icon(icon, color: AppColors.forestGreen, size: 15.sp),
//           ),
//           SizedBox(height: 0.9.h),
//           Text(
//             value,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: context.textTheme.titleLarge,
//           ),
//           SizedBox(height: 0.2.h),
//           Text(
//             title,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: context.textTheme.labelLarge,
//           ),
//           SizedBox(height: 0.2.h),
//           Text(
//             caption,
//             maxLines: 2,
//             overflow: TextOverflow.ellipsis,
//             style: context.textTheme.bodySmall?.copyWith(
//               color: context.colorScheme.onSurfaceVariant,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class _HeroMetric extends StatelessWidget {
  const _HeroMetric({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.6.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.09)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: context.textTheme.titleMedium?.copyWith(color: AppColors.white, fontWeight: FontWeight.w700)),
          SizedBox(height: 0.2.h),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.labelSmall?.copyWith(color: AppColors.white.withValues(alpha: 0.78)),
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
    return AppGlassCard(
      padding: EdgeInsets.all(4.2.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
    final cardBackground = isDark ? const Color(0xFF1D4B2A) : AppColors.forestGreen;
    final accentBackground = isDark ? AppColors.mintSoft.withValues(alpha: 0.16) : AppColors.white.withValues(alpha: 0.16);
    final primaryTextColor = AppColors.white;
    final secondaryTextColor = AppColors.white.withValues(alpha: 0.82);
    final arrowColor = AppColors.white.withValues(alpha: 0.84);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 3.3.w, vertical: 1.45.h),
          decoration: BoxDecoration(
            color: cardBackground,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: AppColors.white.withValues(alpha: isDark ? 0.10 : 0.14),
            ),
            boxShadow: AppShadows.small(isDark: isDark),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.5.w),
                    decoration: BoxDecoration(
                      color: accentBackground,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.white.withValues(alpha: 0.12),
                      ),
                    ),
                    child: Icon(model.icon, color: AppColors.white, size: 16.sp),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_outward_rounded,
                    size: 16.sp,
                    color: arrowColor,
                  ),
                ],
              ),
              SizedBox(height: 1.3.h),
              Text(
                model.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: primaryTextColor,
                ),
              ),
              SizedBox(height: 0.35.h),
              Text(
                model.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodySmall?.copyWith(
                  color: secondaryTextColor,
                ),
              ),
              const Spacer(),
              Container(
                height: 0.45.h,
                width: 15.w,
                decoration: BoxDecoration(
                  color: AppColors.mintSoft.withValues(alpha: isDark ? 0.42 : 0.72),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LatestDraftCard extends StatelessWidget {
  const _LatestDraftCard(this.model);

  final DraftModel model;

  @override
  Widget build(BuildContext context) {
    return AppGlassCard(
      onTap: () => Navigator.pushNamed(context, AppRoutes.history),
      padding: EdgeInsets.all(4.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 12.w,
            height: 12.w,
            decoration: BoxDecoration(
              color: AppColors.mintSoft.withValues(alpha: context.isDarkMode ? 0.16 : 0.28),
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Icon(Icons.mail_outline_rounded, color: AppColors.forestGreen, size: 17.sp),
          ),
          SizedBox(width: 3.2.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        model.subject,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleMedium,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      model.timeAgo,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 0.45.h),
                Text(
                  model.preview,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  'Open >',
                  style: context.textTheme.labelLarge?.copyWith(
                    color: AppColors.forestGreen,
                    fontWeight: FontWeight.w700,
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

class _TemplateCard extends StatelessWidget {
  const _TemplateCard(this.model);

  final TemplateModel model;

  @override
  Widget build(BuildContext context) {
    final repository = context.watch<AppRepository>();
    return SizedBox(
      width: 44.w,
      child: AppGlassCard(
        padding: EdgeInsets.all(2.8.w),
        onTap: () => Navigator.pushNamed(
          context,
          AppRoutes.emailGenerator,
          arguments: repository.buildTemplateDraft(model),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(2.4.w),
                  decoration: BoxDecoration(
                    color: AppColors.mintSoft.withValues(alpha: context.isDarkMode ? 0.16 : 0.28),
                    borderRadius: BorderRadius.circular(AppRadius.circular),
                  ),
                  child: Icon(model.icon, color: AppColors.forestGreen, size: 16.sp),
                ),
                const Spacer(),
                AppFavoriteIconButton(
                  isFavorite: repository.isTemplateFavorite(model),
                  onPressed: () => repository.toggleTemplateFavorite(model),
                  size: 18,
                ),
              ],
            ),
            SizedBox(height: 1.h),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(model.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: context.textTheme.titleMedium),
                  SizedBox(height: 0.35.h),
                  Text(model.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: context.textTheme.bodySmall),
                ],
              ),
            ),
            SizedBox(height: 0.8.h),
            Text(
              model.category,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.labelSmall?.copyWith(
                color: AppColors.forestGreen,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PromptCard extends StatelessWidget {
  const _PromptCard(this.model);

  final PromptModel model;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 58.w,
      child: AppGlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(2.4.w),
              decoration: BoxDecoration(
                color: AppColors.mintSoft.withValues(alpha: context.isDarkMode ? 0.16 : 0.28),
                borderRadius: BorderRadius.circular(AppRadius.circular),
              ),
              child: Icon(Icons.bolt_rounded, size: 14.sp, color: AppColors.forestGreen),
            ),
            SizedBox(height: 1.h),
            Text(
              model.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.titleMedium,
            ),
            SizedBox(height: 0.6.h),
            Expanded(
              child: Text(
                model.prompt,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
            title: 'Email Templates',
            subtitle: 'Browse, search, and favorite polished templates',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSearchBar(hintText: 'Search templates', onChanged: vm.updateSearch),
                SizedBox(height: 1.8.h),
                SizedBox(
                  height: 5.2.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: vm.categories.length,
                    separatorBuilder: (_, __) => SizedBox(width: 2.w),
                    itemBuilder: (_, index) {
                      final category = vm.categories[index];
                      return AppChip(
                        label: category,
                        selected: category == vm.selectedCategory,
                        onTap: () => vm.selectCategory(category),
                      );
                    },
                  ),
                ),
                SizedBox(height: 2.h),
                GridView.builder(
                  itemCount: vm.templates.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.02,
                    mainAxisSpacing: 2.h,
                    crossAxisSpacing: 3.w,
                  ),
                  itemBuilder: (_, index) {
                    final template = vm.templates[index];
                    return AppGlassCard(
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.emailGenerator,
                        arguments: repository.buildTemplateDraft(template),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(3.w),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(AppRadius.md),
                                ),
                                child: Icon(template.icon, color: AppColors.primary),
                              ),
                              const Spacer(),
                              AppFavoriteIconButton(
                                isFavorite: repository.isTemplateFavorite(template),
                                onPressed: () => repository.toggleTemplateFavorite(template),
                                size: 18,
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(template.title, style: context.textTheme.titleMedium),
                          const SizedBox(height: 4),
                          Text(template.description, maxLines: 3, overflow: TextOverflow.ellipsis, style: context.textTheme.bodySmall),
                          const SizedBox(height: 8),
                          AppTag(label: template.category),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class WorkspacePage extends StatelessWidget {
  const WorkspacePage({super.key});

  @override
  Widget build(BuildContext context) => const WorkspacePageContent();
}

class WorkspacePageContent extends StatelessWidget {
  const WorkspacePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WorkspaceViewModel(context.read<AppRepository>()),
      child: Consumer<WorkspaceViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Workspace',
            subtitle: 'Client work, project tracking, and revenue at a glance',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSectionGrid(
                  crossAxisCount: 2,
                  children: vm.stats.map((item) => AppStatCard(model: item)).toList(),
                ),
                SizedBox(height: 2.2.h),
                AppSectionHeader(
                  title: 'Workspace hubs',
                  subtitle: 'Jump into deeper workspace screens',
                ),
                SizedBox(height: 1.2.h),
                _HubTile(
                  title: 'Freelancer Workspace',
                  subtitle: 'Dashboard, clients, projects, and payments',
                  icon: Icons.work_outline_rounded,
                  route: AppRoutes.freelancerWorkspace,
                ),
                _HubTile(
                  title: 'Smart Dashboard',
                  subtitle: 'Charts, deadlines, follow-ups, and recent clients',
                  icon: Icons.query_stats_rounded,
                  route: AppRoutes.smartDashboard,
                ),
                _HubTile(
                  title: 'Smart Email Analyzer',
                  subtitle: 'Summary, tasks, contacts, and review actions',
                  icon: Icons.analytics_rounded,
                  route: AppRoutes.smartEmailAnalyzer,
                ),
                _HubTile(
                  title: 'Saved Important Dates',
                  subtitle: 'Birthdays, anniversaries, and reminders',
                  icon: Icons.event_note_rounded,
                  route: AppRoutes.savedImportantDates,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HubTile extends StatelessWidget {
  const _HubTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.3.h),
      child: AppGlassCard(
        onTap: () => Navigator.pushNamed(context, route),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(icon, color: AppColors.primary),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(subtitle, style: context.textTheme.bodySmall),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) => const HistoryPageContent();
}

class HistoryPageContent extends StatelessWidget {
  const HistoryPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HistoryViewModel(context.read<AppRepository>()),
      child: Consumer<HistoryViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'History',
            showAppBar: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _HistoryHeader(),
                SizedBox(height: 1.8.h),
                _HistorySearchBar(onChanged: vm.updateSearch),
                SizedBox(height: 1.6.h),
                SizedBox(
                  height: 5.2.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: vm.filters.length,
                    separatorBuilder: (_, __) => SizedBox(width: 2.w),
                    itemBuilder: (_, index) {
                      final filter = vm.filters[index];
                      return _HistoryFilterChip(
                        label: filter,
                        selected: filter == vm.selectedFilter,
                        onTap: () => vm.selectFilter(filter),
                      );
                    },
                  ),
                ),
                SizedBox(height: 2.h),
                if (vm.history.isEmpty)
                  const AppEmptyState(
                    title: 'No history items',
                    subtitle: 'Generate emails or replies to populate your history.',
                    icon: Icons.history_rounded,
                  )
                else
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    child: Column(
                      key: ValueKey<String>('${vm.selectedFilter}_${vm.history.length}_${vm.searchQuery}'),
                      children: vm.history.map((item) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 1.6.h),
                          child: _HistoryFeedCard(
                            item: item,
                            onOpen: () => Navigator.pushNamed(context, AppRoutes.historyDetail, arguments: item),
                            onEdit: () => Navigator.pushNamed(context, AppRoutes.historyDetail, arguments: item),
                            onDelete: () {
                              AppConfirmationDialog.show(
                                context,
                                title: 'Delete draft',
                                message: 'This item will be removed from local history.',
                                onConfirm: () async {
                                  await context.read<AppRepository>().deleteHistoryMessage(item);
                                  AppUiActions.showMessage(context, 'Deleted locally');
                                },
                              );
                            },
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
    );
  }
}

class _HistoryHeader extends StatelessWidget {
  const _HistoryHeader();

  @override
  Widget build(BuildContext context) {
    return Text(
      'History',
      style: context.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _HistorySearchBar extends StatelessWidget {
  const _HistorySearchBar({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.isDarkMode ? AppColors.cardDark.withValues(alpha: 0.84) : AppColors.backgroundSoft,
        borderRadius: BorderRadius.circular(AppRadius.circular),
        border: Border.all(
          color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight,
        ),
        boxShadow: AppShadows.small(isDark: context.isDarkMode),
      ),
      child: AppSearchBar(
        hintText: 'Search your best drafts...',
        onChanged: onChanged,
      ),
    );
  }
}

class _HistoryFilterChip extends StatelessWidget {
  const _HistoryFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final background = selected
        ? AppColors.forestGreen
        : (context.isDarkMode ? AppColors.cardDark.withValues(alpha: 0.88) : AppColors.white);
    final textColor = selected ? AppColors.white : AppColors.forestGreen;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 4.2.w, vertical: 0.95.h),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: selected
                  ? AppColors.forestGreen
                  : (context.isDarkMode ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                Icon(Icons.check_rounded, size: 14.sp, color: AppColors.mintSoft),
                SizedBox(width: 1.4.w),
              ],
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.visible,
                style: context.textTheme.labelMedium?.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HistoryFeedCard extends StatelessWidget {
  const _HistoryFeedCard({
    required this.item,
    required this.onOpen,
    required this.onEdit,
    required this.onDelete,
  });

  final MessageModel item;
  final VoidCallback onOpen;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final isEmail = item.channel.toLowerCase() == 'email';
    final typeLabel = isEmail ? 'Generated Email' : 'Reply Draft';
    final targetLabel = isEmail ? 'Client' : 'Reply To';
    final toneLabel = item.channel.toLowerCase() == 'whatsapp'
        ? 'Friendly'
        : item.channel.toLowerCase() == 'linkedin'
            ? 'Professional'
            : 'Formal';

    return AppGlassCard(
      onTap: onOpen,
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 12.w,
                height: 12.w,
                decoration: BoxDecoration(
                  color: AppColors.mintSoft.withValues(alpha: context.isDarkMode ? 0.16 : 0.28),
                  borderRadius: BorderRadius.circular(AppRadius.circular),
                ),
                child: Icon(
                  isEmail ? Icons.email_outlined : Icons.reply_rounded,
                  color: AppColors.forestGreen,
                  size: 17.sp,
                ),
              ),
              SizedBox(width: 3.2.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      typeLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: AppColors.forestGreen,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 0.35.h),
                    Text(
                      item.subject,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 2.w),
              Text(
                item.time,
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          SizedBox(height: 1.2.h),
          Wrap(
            spacing: 2.6.w,
            runSpacing: 0.8.h,
            children: [
              _HistoryMetaPill(
                icon: Icons.person_outline_rounded,
                label: '$targetLabel: ${item.sender}',
              ),
              const _HistoryMetaPill(
                icon: Icons.language_rounded,
                label: 'English',
              ),
              _HistoryMetaPill(
                icon: Icons.tune_rounded,
                label: toneLabel,
              ),
            ],
          ),
          SizedBox(height: 1.2.h),
          Text(
            item.preview,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 1.4.h),
          Row(
            children: [
              _HistoryChannelBadge(channel: item.channel),
              const Spacer(),
              _HistoryActionButton(
                icon: Icons.edit_outlined,
                color: AppColors.forestGreen,
                onTap: onEdit,
              ),
              SizedBox(width: 2.2.w),
              _HistoryActionButton(
                icon: Icons.delete_outline_rounded,
                color: AppColors.error,
                onTap: onDelete,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HistoryMetaPill extends StatelessWidget {
  const _HistoryMetaPill({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.75.h),
      decoration: BoxDecoration(
        color: context.isDarkMode ? AppColors.cardDark.withValues(alpha: 0.9) : AppColors.backgroundSoft,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(
          color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.05) : AppColors.borderLight,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14.sp, color: AppColors.forestGreen),
          SizedBox(width: 1.4.w),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryChannelBadge extends StatelessWidget {
  const _HistoryChannelBadge({required this.channel});

  final String channel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.2.w, vertical: 0.75.h),
      decoration: BoxDecoration(
        color: AppColors.mintSoft.withValues(alpha: context.isDarkMode ? 0.16 : 0.28),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        channel,
        style: context.textTheme.labelSmall?.copyWith(
          color: AppColors.forestGreen,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _HistoryActionButton extends StatelessWidget {
  const _HistoryActionButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.circular),
        child: Container(
          width: 10.5.w,
          height: 10.5.w,
          decoration: BoxDecoration(
            color: context.isDarkMode ? AppColors.cardDark.withValues(alpha: 0.86) : AppColors.white,
            borderRadius: BorderRadius.circular(AppRadius.circular),
            border: Border.all(
              color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight,
            ),
            boxShadow: AppShadows.small(isDark: context.isDarkMode),
          ),
          child: Icon(icon, color: color, size: 16.sp),
        ),
      ),
    );
  }
}

class HistoryDetailPage extends StatelessWidget {
  const HistoryDetailPage({super.key, required this.message});

  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HistoryDetailViewModel(message),
      child: Consumer<HistoryDetailViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'History Detail',
            subtitle: 'Review, rewrite, and send this message',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(vm.message.subject, style: context.textTheme.titleLarge),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 2.w,
                        runSpacing: 1.h,
                        children: [
                          AppTag(label: vm.message.channel),
                          AppTag(label: vm.message.time),
                          AppTag(label: vm.message.sender),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                AppSectionHeader(
                  title: 'Original Email',
                  subtitle: 'The message captured in your local history',
                ),
                AppGlassCard(
                  child: Text(vm.originalBody, style: context.textTheme.bodyMedium),
                ),
                SizedBox(height: 2.h),
                AppTextPreferencesButton(
                  label: 'Rewrite / Modify AI',
                  sheetTitle: 'Rewrite Settings',
                  tone: vm.tone,
                  length: vm.length,
                  emojiLevel: vm.emoji,
                  onToneChanged: vm.setTone,
                  onLengthChanged: vm.setLength,
                  onEmojiLevelChanged: vm.setEmoji,
                ),
                AppSectionHeader(
                  title: 'Modified Preview',
                  subtitle: 'Updated instantly from the selected rewrite settings',
                ),
                AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AppTag(label: vm.tone),
                          SizedBox(width: 2.w),
                          AppTag(label: vm.length),
                          SizedBox(width: 2.w),
                          AppTag(label: vm.emoji),
                        ],
                      ),
                      SizedBox(height: 1.4.h),
                      Text(vm.modifiedBody, style: context.textTheme.bodyMedium),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Expanded(
                      child: AppOutlinedButton(
                        label: 'Copy',
                        onPressed: () async {
                          final edited = await AppUiActions.editText(
                            context,
                            initialValue: vm.modifiedBody,
                            title: 'Edit before copy',
                          );
                          if (edited != null) {
                            await AppUiActions.copyText(context, edited);
                          }
                        },
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: AppOutlinedButton(
                        label: 'Share',
                        onPressed: () async {
                          final edited = await AppUiActions.editText(
                            context,
                            initialValue: vm.modifiedBody,
                            title: 'Edit before share',
                          );
                          if (edited != null) {
                            await AppUiActions.shareText(context, edited);
                          }
                        },
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: AppPrimaryButton(
                        label: 'Send Email',
                        expanded: false,
                        icon: Icons.send_rounded,
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.emailGenerator,
                            arguments: vm.toDraft(),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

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
          subtitle: 'Personalize the writing experience',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppGlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(2.4.w),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                          ),
                          child: Icon(Icons.palette_rounded, color: AppColors.primary, size: 22.sp),
                        ),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Appearance', style: context.textTheme.titleLarge),
                              const SizedBox(height: 4),
                              Text(
                                'Theme, notifications, and typography controls.',
                                style: context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ),
                        AppTag(label: '${(themeVm.fontScale * 100).round()}%'),
                      ],
                    ),
                    SizedBox(height: 2.h),
                    Text('Theme mode', style: context.textTheme.titleMedium),
                    SizedBox(height: 1.h),
                    Wrap(
                      spacing: 2.w,
                      runSpacing: 1.h,
                      children: const [
                        ThemeMode.system,
                        ThemeMode.light,
                        ThemeMode.dark,
                      ].map((mode) {
                        final selected = vm.themeMode == mode;
                        final label = switch (mode) {
                          ThemeMode.system => 'System',
                          ThemeMode.light => 'Light',
                          ThemeMode.dark => 'Dark',
                        };
                        return AppChip(
                          label: label,
                          selected: selected,
                          onTap: () => vm.setThemeMode(mode),
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 2.h),
                    Container(
                      padding: EdgeInsets.all(3.4.w),
                      decoration: BoxDecoration(
                        color: context.isDarkMode ? AppColors.cardDark : AppColors.surfaceLight,
                        borderRadius: BorderRadius.circular(AppRadius.xl),
                        border: Border.all(color: context.colorScheme.outlineVariant),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(2.2.w),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.notifications_active_rounded, color: AppColors.primary, size: 20.sp),
                          ),
                          SizedBox(width: 3.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Notifications', style: context.textTheme.titleMedium),
                                const SizedBox(height: 4),
                                Text(
                                  'Turn on reminders and updates.',
                                  style: context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant),
                                ),
                              ],
                            ),
                          ),
                          Switch.adaptive(
                            value: vm.notificationsEnabled,
                            onChanged: vm.toggleNotifications,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 1.6.h),
                    Container(
                      padding: EdgeInsets.all(3.4.w),
                      decoration: BoxDecoration(
                        color: context.isDarkMode ? AppColors.cardDark : AppColors.surfaceLight,
                        borderRadius: BorderRadius.circular(AppRadius.xl),
                        border: Border.all(color: context.colorScheme.outlineVariant),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(2.2.w),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.12),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.text_fields_rounded, color: AppColors.primary, size: 20.sp),
                              ),
                              SizedBox(width: 3.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Font size', style: context.textTheme.titleMedium),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Scale the interface typography.',
                                      style: context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant),
                                    ),
                                  ],
                                ),
                              ),
                              AppTag(label: '${(themeVm.fontScale * 100).round()}%'),
                            ],
                          ),
                          SizedBox(height: 1.8.h),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: AppColors.primary,
                              inactiveTrackColor: context.isDarkMode ? AppColors.borderDark : AppColors.borderLight,
                              thumbColor: AppColors.primary,
                              overlayColor: AppColors.primary.withValues(alpha: 0.12),
                            ),
                            child: Slider(
                              min: 0.9,
                              max: 1.12,
                              divisions: 11,
                              value: themeVm.fontScale,
                              onChanged: (value) => vm.setFontScale(value),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Small', style: context.textTheme.labelSmall),
                              Text('Default', style: context.textTheme.labelSmall),
                              Text('Large', style: context.textTheme.labelSmall),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 2.h),
              AppSectionHeader(title: 'Support', subtitle: 'Useful app links and info'),
              SizedBox(height: 1.2.h),
              ...[
                'About',
                'Privacy',
                'Terms',
                'Rate App',
                'Share App',
                'Feedback',
              ].map((label) => Padding(
                    padding: EdgeInsets.only(bottom: 1.1.h),
                    child: AppGlassCard(
                      child: Row(
                        children: [
                          Expanded(child: Text(label, style: context.textTheme.titleMedium)),
                          const Icon(Icons.chevron_right_rounded),
                        ],
                      ),
                    ),
                  )),
              SizedBox(height: 2.h),
              AppSectionHeader(title: 'App data', subtitle: 'Centralized dummy collections used across the app'),
              SizedBox(height: 1.2.h),
              Wrap(
                spacing: 2.w,
                runSpacing: 1.2.h,
                children: [
                  AppTag(label: '${repository.clients.length} clients'),
                  AppTag(label: '${repository.projects.length} projects'),
                  AppTag(label: '${repository.historyMessages.length} history items'),
                  AppTag(label: '${repository.templates.length} templates'),
                  AppTag(label: '${repository.aiTools.length} tools'),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
