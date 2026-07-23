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
            subtitle: 'Search, filter, and revisit your drafts',
            showAppBarDivider: false,
            extendBehindAppBar: false,
            usePremiumGreenAppBar: true,
            showPremiumAppBarAccent: false,
            showPremiumAppBarGlows: false,
            premiumAppBarIcon: Icons.history_edu_rounded,
            premiumAppBarIconSize: 18.5.sp,
            appBarBottomHeight: 4.h,
            appBarBottom: Padding(
              padding: EdgeInsets.fromLTRB(4.w, 0, 4.w, 1.4.h),
              child: _HistorySearchBar(onChanged: vm.updateSearch, onGreenAppBar: true),
            ),
            actions: [
              _HistoryAppBarFilterButton(
                selectedFilter: vm.selectedFilter,
                filters: vm.filters,
                onFilterSelected: vm.selectFilter,
              ),
              SizedBox(width: 4.w),
            ],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: vm.filters.map((filter) {
                      return Padding(
                        padding: EdgeInsets.only(right: 2.w),
                        child: _HistoryFilterChip(
                          label: filter,
                          selected: filter == vm.selectedFilter,
                          onTap: () => vm.selectFilter(filter),
                        ),
                      );
                    }).toList(growable: false),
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
                SizedBox(height: 12.h),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HistorySearchBar extends StatelessWidget {
  const _HistorySearchBar({
    required this.onChanged,
    this.onGreenAppBar = false,
  });

  final ValueChanged<String> onChanged;
  final bool onGreenAppBar;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    if (onGreenAppBar) {
      return Container(
        height: 5.5.h,
        padding: EdgeInsets.symmetric(horizontal: 0.8.w),
        decoration: const BoxDecoration(),
        child: AppSearchBar(
          hintText: 'Search your best drafts...',
          onChanged: onChanged,
        ),
      );
    }

    final fillColor = onGreenAppBar
        ? AppColors.white.withValues(alpha: 0.14)
        : (isDark ? AppColors.cardDark.withValues(alpha: 0.84) : AppColors.backgroundSoft);
    final borderColor = onGreenAppBar
        ? AppColors.white.withValues(alpha: 0.20)
        : (isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight);
    final textColor = onGreenAppBar ? AppColors.white : context.colorScheme.onSurface;
    final hintColor = onGreenAppBar
        ? AppColors.mintSoft.withValues(alpha: 0.86)
        : context.colorScheme.onSurfaceVariant;

    return Container(
      height: onGreenAppBar ? 5.6.h : null,
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(AppRadius.circular),
        border: Border.all(color: borderColor),
        boxShadow: onGreenAppBar ? null : AppShadows.small(isDark: isDark),
      ),
      child: onGreenAppBar
          ? TextField(
              onChanged: onChanged,
              style: context.textTheme.bodyMedium?.copyWith(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
              cursorColor: AppColors.mintSoft,
              decoration: InputDecoration(
                hintText: 'Search your best drafts...',
                hintStyle: context.textTheme.bodySmall?.copyWith(
                  color: hintColor,
                  fontWeight: FontWeight.w600,
                ),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: AppColors.mintSoft,
                  size: 18.sp,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 1.45.h),
              ),
            )
          : AppSearchBar(
              hintText: 'Search your best drafts...',
              onChanged: onChanged,
            ),
    );
  }
}

class _HistoryAppBarFilterButton extends StatelessWidget {
  const _HistoryAppBarFilterButton({
    required this.selectedFilter,
    required this.filters,
    required this.onFilterSelected,
  });

  final String selectedFilter;
  final List<String> filters;
  final ValueChanged<String> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _showHistoryFilterSheet(context, selectedFilter, filters, onFilterSelected),
        borderRadius: BorderRadius.circular(AppRadius.circular),
        child: Container(
          width: 10.5.w,
          height: 10.5.w,
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(AppRadius.circular),
            border: Border.all(color: AppColors.white.withValues(alpha: 0.16)),
          ),
          child: Icon(Icons.tune_rounded, color: AppColors.mintSoft, size: 18.sp),
        ),
      ),
    );
  }
}

void _showHistoryFilterSheet(
  BuildContext context,
  String selectedFilter,
  List<String> filters,
  ValueChanged<String> onFilterSelected,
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
            Text('Filter history', style: sheetContext.textTheme.titleLarge),
            SizedBox(height: 0.6.h),
            Text(
              'Switch between saved draft views',
              style: sheetContext.textTheme.bodySmall?.copyWith(
                color: sheetContext.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 1.6.h),
            Wrap(
              spacing: 2.4.w,
              runSpacing: 1.h,
              children: filters.map((filter) {
                return _HistoryFilterChip(
                  label: filter,
                  selected: selectedFilter == filter,
                  onTap: () {
                    onFilterSelected(filter);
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
    final accentColor = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;
    final isEmail = item.channel.toLowerCase() == 'email';
    final typeLabel = isEmail ? 'Generated Email' : 'Reply Draft';
    final targetLabel = isEmail ? 'Client' : 'Reply To';
    final toneLabel = item.channel.toLowerCase() == 'whatsapp'
        ? 'Friendly'
        : item.channel.toLowerCase() == 'linkedin'
            ? 'Professional'
            : 'Formal';

    final isDark = context.isDarkMode;
    final cardColor = isDark ? AppColors.cardDark.withValues(alpha: 0.9) : AppColors.white.withValues(alpha: 0.98);
    final borderColor = isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.forestGreen.withValues(alpha: 0.12);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onOpen,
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
                    width: 1.1.w,
                    color: accentColor.withValues(alpha: isDark ? 0.72 : 0.84),
                  ),
                ),
                Positioned(
                  right: -12.w,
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
                Padding(
                  padding: EdgeInsets.fromLTRB(4.4.w, 1.75.h, 3.4.w, 1.65.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 12.8.w,
                            height: 12.8.w,
                            decoration: BoxDecoration(
                              color: AppColors.mintSoft.withValues(alpha: isDark ? 0.14 : 0.30),
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                              border: Border.all(color: accentColor.withValues(alpha: 0.12)),
                            ),
                            child: Icon(
                              isEmail ? Icons.mark_email_read_rounded : Icons.reply_rounded,
                              color: accentColor,
                              size: 18.sp,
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
                                    color: accentColor,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                SizedBox(height: 0.45.h),
                                Text(
                                  item.subject,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    height: 1.12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 1.25.h),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.05.h),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.surfaceDark.withValues(alpha: 0.58)
                              : AppColors.backgroundSoft.withValues(alpha: 0.82),
                          borderRadius: BorderRadius.circular(AppRadius.md),
                          border: Border.all(
                            color: isDark ? AppColors.white.withValues(alpha: 0.05) : AppColors.forestGreen.withValues(alpha: 0.07),
                          ),
                        ),
                        child: Text(
                          item.preview,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                            height: 1.35,
                          ),
                        ),
                      ),
                      SizedBox(height: 1.25.h),
                      Wrap(
                        spacing: 2.w,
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
                      SizedBox(height: 1.35.h),
                      Row(
                        children: [
                          _HistoryChannelBadge(channel: item.channel),
                          SizedBox(width: 2.w),
                          Icon(Icons.schedule_rounded, size: 14.sp, color: context.colorScheme.onSurfaceVariant),
                          SizedBox(width: 1.2.w),
                          Expanded(
                            child: Text(
                              item.time,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.labelSmall?.copyWith(
                                color: context.colorScheme.onSurfaceVariant,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          SizedBox(width: 2.w),
                          _HistoryActionButton(
                            icon: Icons.edit_outlined,
                            color: accentColor,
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
                ),
              ],
            ),
          ),
        ),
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
    final accentColor = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;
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
          Icon(icon, size: 14.sp, color: accentColor),
          SizedBox(width: 1.4.w),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.isDarkMode ? AppColors.white.withValues(alpha: 0.92) : context.colorScheme.onSurfaceVariant,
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
    final badgeTextColor = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.2.w, vertical: 0.75.h),
      decoration: BoxDecoration(
        color: AppColors.mintSoft.withValues(alpha: context.isDarkMode ? 0.16 : 0.28),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        channel,
        style: context.textTheme.labelSmall?.copyWith(
          color: badgeTextColor,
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
    final resolvedColor = context.isDarkMode && color == AppColors.forestGreen ? AppColors.mintSoft : color;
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
          child: Icon(icon, color: resolvedColor, size: 16.sp),
        ),
      ),
    );
  }
}

