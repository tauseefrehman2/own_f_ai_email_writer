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

class EmailGeneratorPage extends StatelessWidget {
  const EmailGeneratorPage({super.key, this.initialDraft});

  final DraftModel? initialDraft;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EmailGeneratorViewModel(
        context.read<AppRepository>(),
        initialDraft: initialDraft,
      ),
      child: Consumer<EmailGeneratorViewModel>(
        builder: (context, vm, _) {
          final repository = context.read<AppRepository>();
          return AppPageScaffold(
            title: 'Email Generator',
            subtitle: 'Build high-quality emails with focused controls',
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
                            child: AppSectionHeader(
                              title: 'Output Language',
                              subtitle: 'Pick the language before writing the email',
                            ),
                          ),
                          const AppTag(label: 'Compose', isPremium: true),
                        ],
                      ),
                      SizedBox(height: 1.h),
                      AppLanguagePickerButton(
                        value: vm.language,
                        onChanged: vm.setLanguage,
                      ),
                      SizedBox(height: 1.h),
                      AppSectionHeader(
                        title: 'Start Writing',
                        subtitle: 'Enter the email idea, details, or prompt',
                      ),
                      Stack(
                        children: [
                          TextField(
                            controller: vm.subjectController,
                            minLines: 8,
                            maxLines: 12,
                            textAlignVertical: TextAlignVertical.top,
                            decoration: InputDecoration(
                              hintText: 'Start typing your email here...',
                              alignLabelWithHint: true,
                              contentPadding: EdgeInsets.fromLTRB(4.w, 2.6.h, 4.w, 8.2.h),
                            ),
                          ),
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 1.2.h,
                            child: Center(
                              child: AppVoiceInputButton(
                                isListening: vm.isListening,
                                enabled: true,
                                onTap: () async {
                                  await vm.toggleSpeechInput();
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (vm.speechError.isNotEmpty) ...[
                        SizedBox(height: 0.8.h),
                        Text(
                          vm.speechError,
                          style: context.textTheme.bodySmall?.copyWith(color: AppColors.error),
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(height: 1.4.h),
                AppTextPreferencesButton(
                  tone: vm.tone,
                  length: vm.length,
                  emojiLevel: vm.emojiLevel,
                  onToneChanged: vm.setTone,
                  onLengthChanged: vm.setLength,
                  onEmojiLevelChanged: vm.setEmojiLevel,
                ),
                SizedBox(height: 2.h),
                AppPrimaryButton(
                  label: 'Generate Email',
                  onPressed: () async {
                    vm.regenerate();
                    await repository.addHistoryMessage(
                      sender: vm.recipientType,
                      channel: 'Email',
                      subject: vm.previewTitle,
                      preview: vm.previewBody,
                      time: 'Just now',
                      pinned: vm.isFavorite,
                    );
                    AppUiActions.showMessage(context, 'Email generated');
                  },
                  icon: Icons.auto_fix_high_rounded,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ReplyEmailPage extends StatelessWidget {
  const ReplyEmailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ReplyEmailViewModel(),
      child: Consumer<ReplyEmailViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Reply Email',
            subtitle: 'Draft crisp responses from long email threads',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: vm.emailController,
                  maxLines: 7,
                  decoration: const InputDecoration(labelText: 'Email to reply to'),
                ),
                SizedBox(height: 1.4.h),
                TextField(
                  controller: vm.instructionsController,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Reply Instructions'),
                ),
                _SectionSelect(label: 'Tone', value: vm.tone, items: vm.tones, onChanged: vm.setTone),
                AppLanguagePickerButton(
                  value: vm.language,
                  onChanged: vm.setLanguage,
                ),
                SizedBox(height: 1.h),
                AppPrimaryButton(
                  label: 'Generate Reply',
                  onPressed: () async {
                    await vm.saveToHistory(context.read<AppRepository>());
                    AppUiActions.showMessage(context, 'Reply generated and saved');
                  },
                  icon: Icons.reply_rounded,
                ),
                SizedBox(height: 2.h),
                AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Preview', style: context.textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text(vm.preview, style: context.textTheme.bodyMedium),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 2.w,
                        runSpacing: 1.h,
                        children: [
                          AppOutlinedButton(
                            label: 'Copy',
                            onPressed: () async {
                              final edited = await AppUiActions.editText(
                                context,
                                initialValue: vm.preview,
                                title: 'Edit before copy',
                              );
                              if (edited != null) {
                                await AppUiActions.copyText(context, edited);
                              }
                            },
                          ),
                          AppOutlinedButton(
                            label: 'Share',
                            onPressed: () async {
                              final edited = await AppUiActions.editText(
                                context,
                                initialValue: vm.preview,
                                title: 'Edit before share',
                              );
                              if (edited != null) {
                                await AppUiActions.shareText(context, edited);
                              }
                            },
                          ),
                        ],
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

class EmailCustomizationPage extends StatelessWidget {
  const EmailCustomizationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EmailCustomizationViewModel(),
      child: Consumer<EmailCustomizationViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Email Customization',
            subtitle: 'Tune tone, length, language, and emoji level',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCustomizationChips(title: 'Tone', values: vm.tones, selected: vm.tone, onChanged: vm.setTone),
                AppCustomizationChips(title: 'Length', values: vm.lengths, selected: vm.length, onChanged: vm.setLength),
                AppCustomizationChips(title: 'Language', values: vm.languages, selected: vm.language, onChanged: vm.setLanguage),
                AppCustomizationChips(title: 'Emoji', values: vm.emojiLevels, selected: vm.emoji, onChanged: vm.setEmoji),
                SizedBox(height: 2.h),
                AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Live preview', style: context.textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text('Tone: ${vm.tone}', style: context.textTheme.bodyMedium),
                      Text('Length: ${vm.length}', style: context.textTheme.bodyMedium),
                      Text('Language: ${vm.language}', style: context.textTheme.bodyMedium),
                      Text('Emoji: ${vm.emoji}', style: context.textTheme.bodyMedium),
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
            showAppBar: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _TemplateLibraryTopBar(),
                SizedBox(height: 1.6.h),
                _TemplateSearchField(onChanged: vm.updateSearch),
                SizedBox(height: 1.4.h),
                SizedBox(
                  height: 5.2.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: vm.categories.length,
                    separatorBuilder: (_, __) => SizedBox(width: 2.w),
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
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TemplateLibraryTopBar extends StatelessWidget {
  const _TemplateLibraryTopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(AppRadius.circular),
            child: Container(
              width: 11.w,
              height: 11.w,
              decoration: BoxDecoration(
                color: context.isDarkMode
                    ? AppColors.cardDark.withValues(alpha: 0.88)
                    : AppColors.white.withValues(alpha: 0.96),
                borderRadius: BorderRadius.circular(AppRadius.circular),
                border: Border.all(
                  color: context.isDarkMode
                      ? AppColors.white.withValues(alpha: 0.06)
                      : AppColors.borderLight,
                ),
                boxShadow: AppShadows.small(isDark: context.isDarkMode),
              ),
              child: Icon(
                Icons.arrow_back_rounded,
                color: context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen,
                size: 17.sp,
              ),
            ),
          ),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Text(
            'Template Library',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _TemplateSearchField extends StatelessWidget {
  const _TemplateSearchField({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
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
    final backgroundColor = selected
        ? AppColors.forestGreen
        : (context.isDarkMode
            ? AppColors.mintSoft.withValues(alpha: 0.12)
            : AppColors.mintSoft.withValues(alpha: 0.26));
    final textColor = selected
        ? AppColors.white
        : (context.isDarkMode ? AppColors.white : AppColors.textLight);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 4.1.w, vertical: 0.95.h),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: selected
                  ? AppColors.forestGreen
                  : (context.isDarkMode
                      ? AppColors.white.withValues(alpha: 0.05)
                      : AppColors.mintSoft.withValues(alpha: 0.34)),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                Icon(Icons.check_rounded, size: 14.sp, color: AppColors.white),
                SizedBox(width: 1.2.w),
              ],
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.labelMedium?.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.w600,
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
    final iconSurface = context.isDarkMode
        ? AppColors.mintSoft.withValues(alpha: 0.14)
        : AppColors.mintSoft.withValues(alpha: 0.24);
    final iconColor = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;

    return AppGlassCard(
      onTap: onTap,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.7.h),
      child: Row(
        children: [
          Container(
            width: 14.w,
            height: 14.w,
            decoration: BoxDecoration(
              color: iconSurface,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(template.icon, color: iconColor, size: 19.sp),
          ),
          SizedBox(width: 3.6.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  template.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 0.35.h),
                Text(
                  template.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 3.w),
          _TemplateFavoriteButton(
            isFavorite: isFavorite,
            onTap: onFavorite,
          ),
        ],
      ),
    );
  }
}

class _TemplateFavoriteButton extends StatelessWidget {
  const _TemplateFavoriteButton({
    required this.isFavorite,
    required this.onTap,
  });

  final bool isFavorite;
  final VoidCallback onTap;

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
          width: 12.5.w,
          height: 12.5.w,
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
            size: 18.sp,
          ),
        ),
      ),
    );
  }
}

class AIToolsPage extends StatelessWidget {
  const AIToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AIToolsViewModel(context.read<AppRepository>()),
      child: Consumer<AIToolsViewModel>(
        builder: (context, vm, _) {
          final repository = context.watch<AppRepository>();
          final fontScale = context.watch<ThemeViewModel>().fontScale;
          return AppPageScaffold(
            title: 'AI Tools',
            showAppBar: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _AIToolsHeader(),
                SizedBox(height: 1.8.h),
                _AIToolsSearchRow(
                  onChanged: vm.updateSearch,
                  selectedCategory: vm.selectedCategory,
                  categories: vm.categories,
                  onCategorySelected: vm.setCategory,
                ),
                SizedBox(height: 1.4.h),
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
                        onTap: () => vm.setCategory(category),
                      );
                    },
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
                  if (vm.featuredTools.isNotEmpty) ...[
                    _AIToolsSectionHeader(
                      title: 'Highlighted Tools',
                      subtitle: 'Most-used writing assistants',
                    ),
                    SizedBox(height: 0.9.h),
                    SizedBox(
                      height: 21.4.h,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: vm.featuredTools.length,
                        separatorBuilder: (_, __) => SizedBox(width: 3.w),
                        itemBuilder: (_, index) {
                          final tool = vm.featuredTools[index];
                          return _FeaturedToolCard(
                            tool: tool,
                            isFavorite: repository.isToolFavorite(tool),
                            onFavorite: () => repository.toggleToolFavorite(tool),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 2.4.h),
                  ],
                  ...vm.groupedTools.entries.where((entry) => entry.value.isNotEmpty).map(
                    (entry) => Padding(
                      padding: EdgeInsets.only(bottom: 2.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _AIToolsSectionHeader(
                            title: entry.key,
                            subtitle: _categorySubtitle(entry.key),
                          ),
                          SizedBox(height: 0.8.h),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              const spacing = 12.0;
                              final isLargeFont = fontScale > 1.02;
                              final itemWidth = (constraints.maxWidth - spacing) / 2;
                              final aspectRatio = isLargeFont ? 0.92 : 1.04;

                              return Wrap(
                                spacing: spacing,
                                runSpacing: 12,
                                children: entry.value.asMap().entries.map((entryItem) {
                                  final index = entryItem.key;
                                  final tool = entryItem.value;
                                  final highlight = tool.title == 'Create Cold Email' ||
                                      tool.title == 'Rewrite' ||
                                      tool.title == 'Improve Writing';
                                  final isOddLastItem =
                                      entry.value.length.isOdd && index == entry.value.length - 1;

                                  return SizedBox(
                                    width: isOddLastItem ? constraints.maxWidth : itemWidth,
                                    child: AspectRatio(
                                      aspectRatio: isOddLastItem
                                          ? (isLargeFont ? 1.9 : 2.15)
                                          : aspectRatio,
                                      child: _ToolGridCard(
                                        tool: tool,
                                        highlight: highlight,
                                        isFavorite: repository.isToolFavorite(tool),
                                        onFavorite: () =>
                                            repository.toggleToolFavorite(tool),
                                        isWide: isOddLastItem,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              );
                            },
                          )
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

class _AIToolsHeader extends StatelessWidget {
  const _AIToolsHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'AI Tools',
          style: context.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 0.4.h),
        Text(
          'Supercharge your writing with specialized AI assistants.',
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _AIToolsSearchRow extends StatelessWidget {
  const _AIToolsSearchRow({
    required this.onChanged,
    required this.selectedCategory,
    required this.categories,
    required this.onCategorySelected,
  });

  final ValueChanged<String> onChanged;
  final String selectedCategory;
  final List<String> categories;
  final ValueChanged<String> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final filterIconColor = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: context.isDarkMode ? AppColors.cardDark.withValues(alpha: 0.84) : AppColors.backgroundSoft,
              borderRadius: BorderRadius.circular(AppRadius.circular),
              border: Border.all(
                color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight,
              ),
              boxShadow: AppShadows.small(isDark: context.isDarkMode),
            ),
            child: AppSearchBar(
              hintText: 'Search for a tool...',
              onChanged: onChanged,
            ),
          ),
        ),
        SizedBox(width: 2.8.w),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _showToolsFilterSheet(context, selectedCategory, categories, onCategorySelected),
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: Container(
              width: 13.w,
              height: 13.w,
              decoration: BoxDecoration(
                color: context.isDarkMode ? AppColors.cardDark.withValues(alpha: 0.88) : AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(
                  color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight,
                ),
                boxShadow: AppShadows.small(isDark: context.isDarkMode),
              ),
              child: Icon(Icons.tune_rounded, color: filterIconColor, size: 18.sp),
            ),
          ),
        ),
      ],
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
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        SizedBox(height: 0.15.h),
        Text(
          subtitle,
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _FeaturedToolCard extends StatelessWidget {
  const _FeaturedToolCard({
    required this.tool,
    required this.isFavorite,
    required this.onFavorite,
  });

  final TemplateModel tool;
  final bool isFavorite;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64.w,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => Navigator.pushNamed(context, AppRoutes.toolDetail, arguments: tool.title),
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  AppColors.forestGreen,
                  Color(0xFF1F5F28),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(AppRadius.xl),
              border: Border.all(color: AppColors.white.withValues(alpha: 0.08)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(2.6.w),
                      decoration: BoxDecoration(
                        color: AppColors.mintSoft.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(tool.icon, color: AppColors.white, size: 18.sp),
                    ),
                    const Spacer(),
                    AppFavoriteIconButton(
                      isFavorite: isFavorite,
                      onPressed: onFavorite,
                      size: 18,
                    ),
                  ],
                ),
                SizedBox(height: 1.6.h),
                Text(
                  tool.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleLarge?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 0.45.h),
                Text(
                  tool.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: AppColors.white.withValues(alpha: 0.82),
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    const _ToolStatusTag(label: 'PRO', premium: true),
                    const Spacer(),
                    Icon(Icons.arrow_forward_rounded, color: AppColors.white, size: 18.sp),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ToolGridCard extends StatelessWidget {
  const _ToolGridCard({
    required this.tool,
    required this.highlight,
    required this.isFavorite,
    required this.onFavorite,
    this.isWide = false,
  });

  final TemplateModel tool;
  final bool highlight;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final iconColor = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;
    final iconBg = highlight
        ? AppColors.mintSoft.withValues(alpha: context.isDarkMode ? 0.18 : 0.30)
        : AppColors.forestGreen.withValues(alpha: context.isDarkMode ? 0.18 : 0.08);
    final titleMaxLines = isWide ? 2 : 1;
    final descriptionMaxLines = isWide ? 2 : 1;
    final hasNewTag = tool.title == 'Translate' || tool.title == 'Questions Generator';
    final hasProTag = tool.title == 'Improve Writing' || tool.title == 'Rewrite';

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, AppRoutes.toolDetail, arguments: tool.title),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Container(
          padding: EdgeInsets.all(3.2.w),
          decoration: BoxDecoration(
            color: context.isDarkMode ? AppColors.cardDark.withValues(alpha: 0.84) : AppColors.white.withValues(alpha: 0.98),
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(
              color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight,
            ),
            boxShadow: AppShadows.small(isDark: context.isDarkMode),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.8.w),
                    decoration: BoxDecoration(
                      color: iconBg,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(tool.icon, color: iconColor, size: 16.sp),
                  ),
                  const Spacer(),
                  if (highlight)
                    Container(
                      width: 10.w,
                      height: 0.45.h,
                      decoration: BoxDecoration(
                        color: AppColors.mintSoft,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 0.9.h),
              Text(
                tool.title,
                maxLines: titleMaxLines,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 0.25.h),
              Expanded(
                child: Text(
                  tool.description,
                  maxLines: descriptionMaxLines,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              SizedBox(height: 0.55.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 1.2.w,
                      runSpacing: 0.25.h,
                      children: [
                        if (hasNewTag) const _ToolStatusTag(label: 'New'),
                        if (hasProTag) const _ToolStatusTag(label: 'PRO', premium: true),
                      ],
                    ),
                  ),
                  AppFavoriteIconButton(
                    isFavorite: isFavorite,
                    onPressed: onFavorite,
                    size: 18,
                  ),
                  SizedBox(width: 1.w),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14.sp,
                    color: context.isDarkMode
                        ? AppColors.mintSoft.withValues(alpha: 0.86)
                        : context.colorScheme.onSurfaceVariant,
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

class EmailHistoryPage extends StatelessWidget {
  const EmailHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EmailHistoryViewModel(context.read<AppRepository>()),
      child: Consumer<EmailHistoryViewModel>(
        builder: (context, vm, _) {
          final repository = context.watch<AppRepository>();
          return AppPageScaffold(
            title: 'Email History',
            subtitle: 'A dedicated email-focused review surface',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSearchBar(hintText: 'Search email history', onChanged: vm.updateSearch),
                SizedBox(height: 1.6.h),
                if (vm.drafts.isEmpty)
                  const AppEmptyState(
                    title: 'No drafts found',
                    subtitle: 'Try a different search term or generate a new email draft.',
                    icon: Icons.history_toggle_off_rounded,
                  )
                else
                  ...vm.drafts
                      .map(
                        (draft) => Padding(
                          padding: EdgeInsets.only(bottom: 1.3.h),
                          child: AppGlassCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(child: Text(draft.subject, style: context.textTheme.titleMedium)),
                                    AppFavoriteIconButton(
                                      isFavorite: repository.isDraftFavorite(draft),
                                      onPressed: () => repository.toggleDraftFavorite(draft),
                                      size: 18,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(draft.recipient, style: context.textTheme.labelMedium?.copyWith(color: AppColors.primary)),
                                const SizedBox(height: 8),
                                Text(draft.preview, style: context.textTheme.bodySmall),
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 2.w,
                                  runSpacing: 1.h,
                                  children: [
                                    AppOutlinedButton(
                                      label: 'Copy',
                                      onPressed: () async {
                                        final edited = await AppUiActions.editText(
                                          context,
                                          initialValue: draft.preview,
                                          title: 'Edit before copy',
                                        );
                                        if (edited != null) {
                                          await AppUiActions.copyText(context, edited);
                                        }
                                      },
                                    ),
                                    AppOutlinedButton(
                                      label: 'Edit',
                                      onPressed: () => Navigator.pushNamed(context, AppRoutes.emailGenerator, arguments: draft),
                                    ),
                                    AppOutlinedButton(
                                      label: 'Save',
                                      onPressed: () async {
                                        await vm.saveDraft(draft);
                                        AppUiActions.showMessage(context, 'Saved again locally');
                                      },
                                    ),
                                    AppOutlinedButton(
                                      label: 'Delete',
                                      onPressed: () {
                                        AppConfirmationDialog.show(
                                          context,
                                          title: 'Delete draft',
                                          message: 'This draft will be removed from local history.',
                                          onConfirm: () async {
                                            await vm.deleteDraft(draft);
                                            AppUiActions.showMessage(context, 'Deleted locally');
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                      .toList(),
              ],
            ),
          );
        },
      ),
    );
  }
}

class GeneratorToolDetailPage extends StatelessWidget {
  const GeneratorToolDetailPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GeneratorToolDetailViewModel(title),
      child: Consumer<GeneratorToolDetailViewModel>(
        builder: (context, vm, _) {
          final repository = context.watch<AppRepository>();
          return AppPageScaffold(
            title: vm.toolTitle,
            subtitle: vm.heroLine,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppGlassCard(
                  padding: EdgeInsets.all(4.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(3.2.w),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppColors.primary.withOpacity(0.22), AppColors.accent.withOpacity(0.18)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                        ),
                        child: Icon(vm.toolIcon, color: AppColors.primary, size: 22.sp),
                      ),
                      SizedBox(width: 3.6.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${vm.toolTitle} Studio', style: context.textTheme.titleLarge),
                            const SizedBox(height: 4),
                            Text(
                              vm.heroLine,
                              style: context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 2.w,
                              runSpacing: 1.h,
                              children: [
                                AppTag(label: vm.outputLanguage),
                                AppTag(label: vm.tone),
                                AppTag(label: vm.length),
                                AppTag(label: vm.audience),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                AppSectionHeader(
                  title: 'Quick Controls',
                  subtitle: 'Tune the generator before creating output',
                ),
                AppLanguagePickerButton(
                  value: vm.outputLanguage,
                  onChanged: vm.setLanguage,
                ),
                AppToolPreferencesButton(
                  tone: vm.tone,
                  length: vm.length,
                  audience: vm.audience,
                  onToneChanged: vm.setTone,
                  onLengthChanged: vm.setLength,
                  onAudienceChanged: vm.setAudience,
                ),
                SizedBox(height: 2.h),
                AppSectionHeader(
                  title: 'Prompt',
                  subtitle: 'Describe what you want the tool to generate',
                ),
                AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: vm.promptController,
                        minLines: 8,
                        maxLines: 12,
                        textAlignVertical: TextAlignVertical.top,
                        decoration: const InputDecoration(
                          hintText: 'Write your prompt, message, or instructions here...',
                          alignLabelWithHint: true,
                        ),
                      ),
                      SizedBox(height: 1.2.h),
                      TextField(
                        controller: vm.notesController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Extra instructions',
                          hintText: 'Add constraints, style notes, or must-have details',
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                AppPrimaryButton(
                  label: 'Generate',
                  icon: Icons.auto_fix_high_rounded,
                  onPressed: () {
                    vm.generate();
                    AppUiActions.showMessage(context, 'Generated preview ready');
                  },
                ),
                SizedBox(height: 2.h),
                AppSectionHeader(
                  title: 'Generated Preview',
                  subtitle: 'You can copy, share, favorite, or edit before using it',
                ),
                AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(3.w),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Row(
                          children: [
                            Icon(vm.toolIcon, color: AppColors.primary, size: 20.sp),
                            SizedBox(width: 2.w),
                            Expanded(
                              child: Text(
                                vm.toolTitle,
                                style: context.textTheme.titleMedium,
                              ),
                            ),
                            AppTag(label: vm.audience),
                          ],
                        ),
                      ),
                      SizedBox(height: 1.4.h),
                      Text(
                        vm.preview,
                        style: context.textTheme.bodyMedium,
                      ),
                      SizedBox(height: 1.8.h),
                      Wrap(
                        spacing: 2.w,
                        runSpacing: 1.h,
                        children: [
                          AppOutlinedButton(
                            label: 'Copy',
                            onPressed: () async {
                              final edited = await AppUiActions.editText(
                                context,
                                initialValue: vm.preview,
                                title: 'Edit before copy',
                              );
                              if (edited != null) {
                                await AppUiActions.copyText(context, edited);
                              }
                            },
                          ),
                          AppOutlinedButton(
                            label: 'Share',
                            onPressed: () async {
                              final edited = await AppUiActions.editText(
                                context,
                                initialValue: vm.preview,
                                title: 'Edit before share',
                              );
                              if (edited != null) {
                                await AppUiActions.shareText(context, edited);
                              }
                            },
                          ),
                          AppOutlinedButton(
                            label: 'Clear',
                            onPressed: () {
                              vm.clear();
                              AppUiActions.showMessage(context, 'Tool cleared');
                            },
                          ),
                          AppFavoriteIconButton(
                            isFavorite: repository.isToolFavoriteByTitle(vm.toolTitle) || vm.isFavorite,
                            onPressed: () {
                              repository.toggleToolFavoriteByTitle(vm.toolTitle);
                              vm.toggleFavorite();
                            },
                            size: 18,
                          ),
                        ],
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

class ThankYouMessagePage extends StatelessWidget {
  const ThankYouMessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThankYouMessageViewModel(),
      child: AppPageScaffold(
        title: 'Thank You Messages',
        subtitle: 'Beautiful gratitude-focused layouts',
        child: const _SimpleCategoryGrid(items: ['Professional', 'Heartfelt', 'Short', 'Gift', 'Meeting']),
      ),
    );
  }
}

class MeetingRequestPage extends StatelessWidget {
  const MeetingRequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MeetingRequestViewModel(),
      child: AppPageScaffold(
        title: 'Meeting Request',
        subtitle: 'Request a meeting with a polished, clear layout',
        child: const _SimpleCategoryGrid(items: ['Warm', 'Brief', 'Formal', 'Persuasive']),
      ),
    );
  }
}

class ImportantDatesPage extends StatelessWidget {
  const ImportantDatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ImportantDatesViewModel(context.read<AppRepository>()),
      child: Consumer<ImportantDatesViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Important Dates',
            subtitle: 'Calendar-style cards for recurring events',
            child: Column(
              children: vm.dates.map((date) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 1.3.h),
                  child: AppGlassCard(
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(3.5.w),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(AppRadius.md),
                          ),
                          child: const Icon(Icons.event_rounded, color: AppColors.primary),
                        ),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(date.title, style: context.textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text(date.date, style: context.textTheme.bodySmall),
                            ],
                          ),
                        ),
                        AppTag(label: date.label),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}

class TaskManagerPage extends StatelessWidget {
  const TaskManagerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TaskManagerViewModel(context.read<AppRepository>()),
      child: Consumer<TaskManagerViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Task Manager',
            subtitle: 'Action-oriented tasks and deadlines',
            child: Column(
              children: vm.tasks.map((task) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 1.3.h),
                  child: AppGlassCard(
                    child: Row(
                      children: [
                        Icon(task.isCompleted ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, color: task.isCompleted ? AppColors.success : AppColors.warning),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(task.title, style: context.textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text(task.dueDate, style: context.textTheme.bodySmall),
                            ],
                          ),
                        ),
                        AppBadge(label: task.priority, color: task.priority == 'High' ? AppColors.error : task.priority == 'Medium' ? AppColors.warning : AppColors.success),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}

class StylishMessagePage extends StatelessWidget {
  const StylishMessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => StylishMessageViewModel(),
      child: Consumer<StylishMessageViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Stylish Message',
            subtitle: 'Unicode and decorative message previews',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCustomizationChips(title: 'Style', values: vm.styles, selected: vm.style, onChanged: vm.setStyle),
                AppCustomizationChips(title: 'Tone', values: vm.tones, selected: vm.tone, onChanged: vm.setTone),
                SizedBox(height: 2.h),
                AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Preview', style: context.textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text(vm.preview, style: context.textTheme.bodyMedium),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 2.w,
                        children: [
                          AppOutlinedButton(
                            label: 'Copy',
                            onPressed: () async {
                              final edited = await AppUiActions.editText(
                                context,
                                initialValue: vm.preview,
                                title: 'Edit before copy',
                              );
                              if (edited != null) {
                                await AppUiActions.copyText(context, edited);
                              }
                            },
                          ),
                          AppOutlinedButton(
                            label: 'Share',
                            onPressed: () async {
                              final edited = await AppUiActions.editText(
                                context,
                                initialValue: vm.preview,
                                title: 'Edit before share',
                              );
                              if (edited != null) {
                                await AppUiActions.shareText(context, edited);
                              }
                            },
                          ),
                        ],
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

class OtherMessageGeneratorsPage extends StatelessWidget {
  const OtherMessageGeneratorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OtherMessageGeneratorsViewModel(),
      child: AppPageScaffold(
        title: 'Other Message Generators',
        subtitle: 'A category gallery for every other message type',
        child: const _SimpleCategoryGrid(items: ['Friendship', 'Motivational', 'Sorry', 'Proposal', 'Pickup', 'Funny', 'Compliment', 'Invitation', 'Festival', 'Caption', 'Status', 'Good Morning', 'Good Night', 'Breakup', 'Appreciation']),
      ),
    );
  }
}

class _SectionSelect extends StatelessWidget {
  const _SectionSelect({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final uniqueItems = items.toSet().toList(growable: false);
    final effectiveValue = uniqueItems.contains(value)
        ? value
        : (uniqueItems.isNotEmpty ? uniqueItems.first : null);
    return Padding(
      padding: EdgeInsets.only(bottom: 1.3.h),
      child: DropdownButtonFormField<String>(
        value: effectiveValue,
        decoration: InputDecoration(labelText: label),
        items: uniqueItems.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
        onChanged: (item) {
          if (item != null) onChanged(item);
        },
      ),
    );
  }
}

class _SimpleCategoryGrid extends StatelessWidget {
  const _SimpleCategoryGrid({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.12,
        mainAxisSpacing: 2.h,
        crossAxisSpacing: 3.w,
      ),
      itemBuilder: (_, index) {
        final item = items[index];
        return AppGlassCard(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_awesome_rounded, color: AppColors.primary, size: 22.sp),
                const SizedBox(height: 10),
                Text(item, style: context.textTheme.titleMedium),
              ],
            ),
          ),
        );
      },
    );
  }
}
