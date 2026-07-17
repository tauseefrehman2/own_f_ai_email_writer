import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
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
          return AppPageScaffold(
            title: AppStrings.appName,
            subtitle: AppStrings.tagline,
            actions: [
              IconButton(
                onPressed: () => context.read<ThemeViewModel>().toggleTheme(
                      context.read<ThemeViewModel>().themeMode != ThemeMode.dark,
                    ),
                icon: Icon(
                  context.watch<ThemeViewModel>().themeMode == ThemeMode.dark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                ),
              ),
            ],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSearchBar(
                  hintText: 'Search drafts, templates, and prompts',
                  onChanged: vm.updateSearch,
                ),
                SizedBox(height: 2.h),
                _QuickActionSection(actions: vm.quickActions),
                SizedBox(height: 2.4.h),
                AppSectionHeader(
                  title: 'Overview',
                  subtitle: 'Your writing and productivity snapshot',
                  action: const AppTag(label: 'Live'),
                ),
                SizedBox(height: 1.6.h),
                AppSectionGrid(
                  crossAxisCount: 2,
                  children: vm.stats.map((item) => AppStatCard(model: item)).toList(),
                ),
                SizedBox(height: 2.4.h),
                AppSectionHeader(
                  title: 'Recent Drafts',
                  subtitle: 'Latest generated and saved content',
                  action: TextButton(
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.history),
                    child: const Text('View all'),
                  ),
                ),
                SizedBox(height: 1.2.h),
                if (vm.recentDrafts.isEmpty)
                  const AppEmptyState(
                    title: 'No recent drafts',
                    subtitle: 'Generate your first email to see drafts here.',
                    icon: Icons.note_alt_rounded,
                  )
                else
                  ...vm.recentDrafts.map(_DraftCard.new),
                SizedBox(height: 2.4.h),
                AppSectionHeader(
                  title: 'Favorite Templates',
                  subtitle: 'Frequently used templates at your fingertips',
                  action: AppTag(label: '${repository.favoriteTemplates.length} saved'),
                ),
                SizedBox(height: 1.2.h),
                if (vm.favoriteTemplates.isEmpty)
                  const AppEmptyState(
                    title: 'No favorite templates',
                    subtitle: 'Tap the star on any template to save it here.',
                    icon: Icons.favorite_border_rounded,
                  )
                else
                  SizedBox(
                    height: 23.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (_, index) => _TemplateCard(vm.favoriteTemplates[index]),
                      separatorBuilder: (_, __) => SizedBox(width: 3.w),
                      itemCount: vm.favoriteTemplates.length,
                    ),
                  ),
                SizedBox(height: 2.4.h),
                const AppSectionHeader(
                  title: 'Recent Prompts',
                  subtitle: 'What you asked the assistant to draft',
                ),
                SizedBox(height: 1.2.h),
                if (vm.recentPrompts.isEmpty)
                  const AppEmptyState(
                    title: 'No prompts yet',
                    subtitle: 'Your past prompt requests will appear here.',
                    icon: Icons.chat_bubble_outline_rounded,
                  )
                else
                  ...vm.recentPrompts.map(_PromptCard.new),
                SizedBox(height: 2.4.h),
                AppGlassCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dark mode', style: context.textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(
                              'Switch the app appearance instantly',
                              style: context.textTheme.bodySmall?.copyWith(color: context.isDarkMode ? AppColors.mutedDark : AppColors.mutedLight),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: context.watch<ThemeViewModel>().themeMode == ThemeMode.dark,
                        onChanged: (value) => context.read<ThemeViewModel>().toggleTheme(value),
                      ),
                    ],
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeader(
          title: 'Quick Actions',
          subtitle: 'Create, reply, organize, and move faster',
          action: const AppTag(label: '5 min'),
        ),
        SizedBox(height: 1.2.h),
        GridView.builder(
          itemCount: actions.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.05,
            mainAxisSpacing: 2.h,
            crossAxisSpacing: 3.w,
          ),
          itemBuilder: (_, index) {
            final item = actions[index];
            return AppActionCard(
              model: item,
              onTap: () => Navigator.pushNamed(context, item.route),
            );
          },
        ),
      ],
    );
  }
}

class _DraftCard extends StatelessWidget {
  const _DraftCard(this.model);

  final DraftModel model;

  @override
  Widget build(BuildContext context) {
    final repository = context.watch<AppRepository>();
    return Padding(
      padding: EdgeInsets.only(bottom: 1.4.h),
      child: AppGlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(model.subject, style: context.textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text(
                        model.recipient,
                        style: context.textTheme.labelMedium?.copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
                AppFavoriteIconButton(
                  isFavorite: repository.isDraftFavorite(model),
                  onPressed: () => repository.toggleDraftFavorite(model),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(model.preview, maxLines: 2, overflow: TextOverflow.ellipsis, style: context.textTheme.bodyMedium),
            const SizedBox(height: 10),
            Row(
              children: [
                AppTag(label: model.timeAgo),
                const Spacer(),
                Icon(Icons.chevron_right_rounded, color: context.isDarkMode ? AppColors.mutedDark : AppColors.mutedLight),
              ],
            ),
          ],
        ),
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
      width: 52.w,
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
                    color: AppColors.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Icon(model.icon, color: AppColors.primary, size: 16.sp),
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
                  Text(model.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(model.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: context.textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: 6),
            AppTag(label: model.category),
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
    return Padding(
      padding: EdgeInsets.only(bottom: 1.2.h),
      child: AppGlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(model.title, style: context.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(model.prompt, style: context.textTheme.bodyMedium),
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
            subtitle: 'Search, filter, and reuse your best drafts',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSearchBar(hintText: 'Search history', onChanged: vm.updateSearch),
                SizedBox(height: 1.6.h),
                SizedBox(
                  height: 5.2.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: vm.filters.length,
                    separatorBuilder: (_, __) => SizedBox(width: 2.w),
                    itemBuilder: (_, index) {
                      final filter = vm.filters[index];
                      return AppChip(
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
                  ...vm.history.map((item) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 1.4.h),
                      child: AppGlassCard(
                        onTap: () => Navigator.pushNamed(context, AppRoutes.historyDetail, arguments: item),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: 6.w,
                                  backgroundColor: AppColors.primary.withOpacity(0.12),
                                  child: Icon(
                                    item.channel == 'Email' ? Icons.email_rounded : Icons.chat_rounded,
                                    color: AppColors.primary,
                                  ),
                                ),
                                SizedBox(width: 3.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.subject,
                                        style: context.textTheme.titleMedium,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        item.sender,
                                        style: context.textTheme.labelMedium?.copyWith(color: AppColors.primary),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    color: context.isDarkMode ? AppColors.surfaceDark : AppColors.surfaceLight,
                                    borderRadius: BorderRadius.circular(AppRadius.pill),
                                  ),
                                  child: Row(
                                    children: [
                                      IconButton(
                                        visualDensity: VisualDensity.compact,
                                        onPressed: () => Navigator.pushNamed(context, AppRoutes.historyDetail, arguments: item),
                                        icon: const Icon(Icons.edit_rounded),
                                      ),
                                      IconButton(
                                        visualDensity: VisualDensity.compact,
                                        onPressed: () {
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
                                        icon: const Icon(Icons.delete_rounded, color: AppColors.error),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              item.preview,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.bodySmall,
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                AppTag(label: item.channel),
                                const SizedBox(width: 8),
                                Text(item.time, style: context.textTheme.labelSmall),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
              ],
            ),
          );
        },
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
