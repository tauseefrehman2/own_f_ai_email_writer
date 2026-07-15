import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:gap/gap.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_duration.dart';
import '../core/constants/app_radius.dart';
import '../core/constants/app_shadows.dart';
import '../core/extensions/context_extensions.dart';
import '../models/app_card_models.dart';
import '../models/app_entity_models.dart';

class AppPageScaffold extends StatelessWidget {
  const AppPageScaffold({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.actions,
    this.scrollable = true,
    this.fab,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final List<Widget>? actions;
  final bool scrollable;
  final Widget? fab;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      floatingActionButton: fab,
      appBar: AppBar(
        titleSpacing: 4.w,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: context.textTheme.titleLarge),
            if (subtitle != null) ...[
              const Gap(2),
              Text(
                subtitle!,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.isDarkMode ? AppColors.mutedDark : AppColors.mutedLight,
                ),
              ),
            ],
          ],
        ),
        actions: actions,
      ),
      body: SafeArea(
        child: scrollable
            ? SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(4.w, 1.5.h, 4.w, 4.h),
                child: child,
              )
            : Padding(
                padding: EdgeInsets.fromLTRB(4.w, 1.5.h, 4.w, 4.h),
                child: child,
              ),
      ),
    );
  }
}

class AppSearchBar extends StatelessWidget {
  const AppSearchBar({super.key, required this.hintText, this.onChanged, this.controller});

  final String hintText;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: const Icon(Icons.search_rounded),
      ),
    );
  }
}

class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.expanded = true,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final button = ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon ?? Icons.flash_on_rounded, size: 18.sp),
      label: Text(label),
    );
    return expanded ? SizedBox(width: double.infinity, child: button) : button;
  }
}

class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon ?? Icons.copy_rounded, size: 18.sp),
      label: Text(label),
    );
  }
}

class AppSectionHeader extends StatelessWidget {
  const AppSectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.action,
  });

  final String title;
  final String subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.textTheme.titleLarge),
              const Gap(4),
              Text(
                subtitle,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.isDarkMode ? AppColors.mutedDark : AppColors.mutedLight,
                ),
              ),
            ],
          ),
        ),
        if (action != null) action!,
      ],
    );
  }
}

class AppGlassCard extends StatelessWidget {
  const AppGlassCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding ?? EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: context.isDarkMode ? AppColors.cardDark.withOpacity(0.92) : Colors.white.withOpacity(0.94),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: context.isDarkMode ? AppColors.borderDark : AppColors.borderLight,
        ),
        boxShadow: AppShadows.soft(isDark: context.isDarkMode),
      ),
      child: child,
    );

    if (onTap == null) return card;
    return Material(
      color: Colors.transparent,
      child: InkWell(borderRadius: BorderRadius.circular(AppRadius.lg), onTap: onTap, child: card),
    );
  }
}

class AppStatCard extends StatelessWidget {
  const AppStatCard({super.key, required this.model});

  final StatCardModel model;

  @override
  Widget build(BuildContext context) {
    return AppGlassCard(
      padding: EdgeInsets.all(3.2.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(2.4.w),
                decoration: BoxDecoration(
                  color: model.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(model.icon, color: model.color, size: 16.sp),
              ),
              const Spacer(),
              Text(
                model.delta,
                style: context.textTheme.labelMedium?.copyWith(color: model.color),
              ),
            ],
          ),
          Gap(1.h),
          Text(model.value, style: context.textTheme.headlineSmall),
          const Gap(2),
          Text(
            model.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.isDarkMode ? AppColors.mutedDark : AppColors.mutedLight,
            ),
          ),
        ],
      ),
    );
  }
}

class AppActionCard extends StatelessWidget {
  const AppActionCard({super.key, required this.model, required this.onTap});

  final ActionCardModel model;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [model.gradientStart, model.gradientEnd],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(AppRadius.lg),
            boxShadow: [
              BoxShadow(
                color: model.gradientStart.withOpacity(0.28),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(2.2.w),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.16),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(model.icon, color: Colors.white, size: 16.sp),
              ),
              Gap(1.2.h),
              Text(model.title, style: context.textTheme.titleMedium?.copyWith(color: Colors.white)),
              const Gap(4),
              Text(
                model.subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodySmall?.copyWith(color: Colors.white.withOpacity(0.88)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppChip extends StatelessWidget {
  const AppChip({super.key, required this.label, this.selected = false, this.onTap});

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final backgroundColor = selected
        ? AppColors.primary
        : (isDark ? AppColors.cardDark : AppColors.lightGreen);
    final textColor = selected
        ? Colors.white
        : (ThemeData.estimateBrightnessForColor(backgroundColor) == Brightness.dark
            ? Colors.white
            : AppColors.textLight);

    return ChoiceChip(
      label: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.labelMedium?.copyWith(color: textColor),
      ),
      selected: selected,
      selectedColor: AppColors.primary,
      backgroundColor: backgroundColor,
      labelPadding: EdgeInsets.symmetric(horizontal: 2.2.w),
      side: BorderSide(color: selected ? AppColors.primary : (isDark ? AppColors.borderDark : AppColors.borderLight)),
      onSelected: onTap == null ? null : (_) => onTap!(),
    );
  }
}

class AppCustomizationChips extends StatelessWidget {
  const AppCustomizationChips({
    super.key,
    required this.title,
    required this.values,
    required this.selected,
    required this.onChanged,
  });

  final String title;
  final List<String> values;
  final String selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.4.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 2.w,
            runSpacing: 1.h,
            children: values
                .map(
                  (value) => AppChip(
                    label: value,
                    selected: value == selected,
                    onTap: () => onChanged(value),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class AppBadge extends StatelessWidget {
  const AppBadge({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = color.withOpacity(0.12);
    final textColor = ThemeData.estimateBrightnessForColor(backgroundColor) == Brightness.dark
        ? Colors.white
        : AppColors.textLight;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 0.8.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(label, style: context.textTheme.labelSmall?.copyWith(color: textColor)),
    );
  }
}

class AppTag extends StatelessWidget {
  const AppTag({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = context.isDarkMode ? AppColors.cardDark : AppColors.lightGreen;
    final textColor = ThemeData.estimateBrightnessForColor(backgroundColor) == Brightness.dark
        ? Colors.white
        : AppColors.textLight;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.7.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(label, style: context.textTheme.labelSmall?.copyWith(color: textColor)),
    );
  }
}

class AppFavoriteIconButton extends StatelessWidget {
  const AppFavoriteIconButton({
    super.key,
    required this.isFavorite,
    required this.onPressed,
    this.size = 20,
  });

  final bool isFavorite;
  final VoidCallback onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minHeight: 36, minWidth: 36),
      onPressed: onPressed,
      icon: Icon(
        isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
        color: AppColors.accent,
        size: size.sp,
      ),
    );
  }
}

class AppTimelineTile extends StatelessWidget {
  const AppTimelineTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leading,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final Widget leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        leading,
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.textTheme.titleSmall),
              const Gap(2),
              Text(
                subtitle,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.isDarkMode ? AppColors.mutedDark : AppColors.mutedLight,
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({super.key, required this.title, required this.subtitle, this.icon});

  final String title;
  final String subtitle;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon ?? Icons.inbox_rounded, size: 28.sp, color: AppColors.primary),
            Gap(2.h),
            Text(title, style: context.textTheme.titleLarge),
            const Gap(4),
            Text(subtitle, textAlign: TextAlign.center, style: context.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class AppLoadingState extends StatelessWidget {
  const AppLoadingState({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(6.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            Gap(2.h),
            Text(message, style: context.textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}

class AppErrorState extends StatelessWidget {
  const AppErrorState({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(6.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline_rounded, size: 28.sp, color: AppColors.error),
            Gap(2.h),
            Text(message, textAlign: TextAlign.center, style: context.textTheme.bodyLarge),
            const Gap(12),
            AppPrimaryButton(label: 'Retry', onPressed: onRetry, icon: Icons.refresh_rounded),
          ],
        ),
      ),
    );
  }
}

class AppConfirmationDialog extends StatelessWidget {
  const AppConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    required this.onConfirm,
  });

  final String title;
  final String message;
  final VoidCallback onConfirm;

  static Future<void> show(
    BuildContext context, {
    required String title,
    required String message,
    required VoidCallback onConfirm,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => AppConfirmationDialog(
        title: title,
        message: message,
        onConfirm: onConfirm,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            onConfirm();
            Navigator.pop(context);
          },
          child: const Text('Confirm'),
        ),
      ],
    );
  }
}

class AppSectionGrid extends StatelessWidget {
  const AppSectionGrid({super.key, required this.children, this.crossAxisCount = 2});

  final List<Widget> children;
  final int crossAxisCount;

  @override
  Widget build(BuildContext context) {
    return AnimationLimiter(
      child: GridView.count(
        crossAxisCount: crossAxisCount,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 2.h,
        crossAxisSpacing: 3.w,
        childAspectRatio: 1.35,
        children: AnimationConfiguration.toStaggeredList(
          duration: AppDuration.medium,
          childAnimationBuilder: (widget) => ScaleAnimation(
            child: FadeInAnimation(child: widget),
          ),
          children: children,
        ),
      ),
    );
  }
}

class AppSlidableCard extends StatelessWidget {
  const AppSlidableCard({
    super.key,
    required this.child,
    this.onEdit,
    this.onDelete,
    this.onCopy,
    this.onShare,
  });

  final Widget child;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onCopy;
  final VoidCallback? onShare;

  @override
  Widget build(BuildContext context) {
    final actions = <Widget>[
      if (onCopy != null)
        SlidableAction(
          onPressed: (_) => onCopy!(),
          backgroundColor: AppColors.primary,
          icon: Icons.copy_rounded,
          label: 'Copy',
        ),
      if (onShare != null)
        SlidableAction(
          onPressed: (_) => onShare!(),
          backgroundColor: AppColors.accent,
          icon: Icons.share_rounded,
          label: 'Share',
        ),
      if (onEdit != null)
        SlidableAction(
          onPressed: (_) => onEdit!(),
          backgroundColor: AppColors.warning,
          icon: Icons.edit_rounded,
          label: 'Edit',
        ),
      if (onDelete != null)
        SlidableAction(
          onPressed: (_) => onDelete!(),
          backgroundColor: AppColors.error,
          icon: Icons.delete_rounded,
          label: 'Delete',
        ),
    ];

    return Slidable(
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        children: actions,
      ),
      child: child,
    );
  }
}
