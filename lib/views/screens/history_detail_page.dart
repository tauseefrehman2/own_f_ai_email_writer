import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_gradients.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/helpers/app_ui_actions.dart';
import '../../core/routes/app_routes.dart';
import '../../models/app_entity_models.dart';
import '../../viewmodels/feature_viewmodels.dart';
import '../../widgets/app_widgets.dart';

class HistoryDetailPage extends StatelessWidget {
  const HistoryDetailPage({super.key, required this.message});

  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HistoryDetailViewModel(message),
      child: Consumer<HistoryDetailViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            extendBody: true,
            backgroundColor: context.isDarkMode ? AppColors.backgroundDark : AppColors.backgroundLight,
            bottomNavigationBar: _HistoryDetailActionDock(
              onCopy: () => _copyWithEdit(context, vm.modifiedBody),
              onShare: () => _shareWithEdit(context, vm.modifiedBody),
              onSend: () => Navigator.pushNamed(
                context,
                AppRoutes.emailGenerator,
                arguments: vm.toDraft(),
              ),
            ),
            body: Container(
              decoration: BoxDecoration(
                gradient: context.isDarkMode ? AppGradients.dark : AppGradients.banner,
              ),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: _HistoryDetailAppBar(
                      title: 'Email Details',
                      subtitle: 'Review, rewrite, copy, or send',
                      isFavorite: vm.message.isPinned,
                      onFavorite: () => AppUiActions.showMessage(context, 'Favorite sync can be added here'),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(4.w, 1.6.h, 4.w, 15.h),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate.fixed([
                        _HistoryDetailSummaryCard(
                          message: vm.message,
                          tone: vm.tone,
                          length: vm.length,
                        ),
                        SizedBox(height: 1.4.h),
                        _HistoryRewritePanel(
                          tone: vm.tone,
                          length: vm.length,
                          emoji: vm.emoji,
                          onTap: () => showAppTextPreferencesBottomSheet(
                            context,
                            title: 'Rewrite Settings',
                            tone: vm.tone,
                            length: vm.length,
                            emojiLevel: vm.emoji,
                            onToneChanged: vm.setTone,
                            onLengthChanged: vm.setLength,
                            onEmojiLevelChanged: vm.setEmoji,
                          ),
                        ),
                        SizedBox(height: 1.4.h),
                        _HistoryEmailPreviewCard(text: vm.modifiedBody),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _copyWithEdit(BuildContext context, String text) async {
    final edited = await AppUiActions.editText(
      context,
      initialValue: text,
      title: 'Edit before copy',
    );
    if (edited != null) {
      await AppUiActions.copyText(context, edited);
    }
  }

  Future<void> _shareWithEdit(BuildContext context, String text) async {
    final edited = await AppUiActions.editText(
      context,
      initialValue: text,
      title: 'Edit before share',
    );
    if (edited != null) {
      await AppUiActions.shareText(context, edited);
    }
  }
}

class _HistoryDetailAppBar extends StatelessWidget {
  const _HistoryDetailAppBar({
    required this.title,
    required this.subtitle,
    required this.isFavorite,
    required this.onFavorite,
  });

  final String title;
  final String subtitle;
  final bool isFavorite;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(4.w, 5.8.h, 4.w, 2.2.h),
      decoration: BoxDecoration(
        color: AppColors.forestGreen,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(AppRadius.xl)),
        boxShadow: [
          BoxShadow(
            color: AppColors.forestGreen.withValues(alpha: context.isDarkMode ? 0.22 : 0.18),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          
          Row(
            children: [
              _RoundHeaderButton(
                icon: Icons.arrow_back_rounded,
                onTap: () => Navigator.pop(context),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleMedium?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w900,
                        height: 1,
                      ),
                    ),
                    SizedBox(height: 0.4.h),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: AppColors.mintSoft.withValues(alpha: 0.90),
                        fontWeight: FontWeight.w600,
                        height: 1,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 3.w),
              _RoundHeaderButton(
                icon: isFavorite ? Icons.star_rounded : Icons.star_border_rounded,
                onTap: onFavorite,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoundHeaderButton extends StatelessWidget {
  const _RoundHeaderButton({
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
            color: AppColors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.white.withValues(alpha: 0.16)),
          ),
          child: Icon(icon, color: AppColors.mintSoft, size: 18.sp),
        ),
      ),
    );
  }
}

class _HeaderGlow extends StatelessWidget {
  const _HeaderGlow({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.mintSoft.withValues(alpha: 0.16),
        ),
      ),
    );
  }
}

class _HistoryDetailSummaryCard extends StatelessWidget {
  const _HistoryDetailSummaryCard({
    required this.message,
    required this.tone,
    required this.length,
  });

  final MessageModel message;
  final String tone;
  final String length;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    return Container(
      padding: EdgeInsets.fromLTRB(4.w, 1.7.h, 4.w, 1.55.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark.withValues(alpha: 0.92) : AppColors.white.withValues(alpha: 0.98),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 12.5.w,
                height: 12.5.w,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: isDark ? 0.14 : 0.10),
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(color: accent.withValues(alpha: 0.14)),
                ),
                child: Icon(Icons.mark_email_read_rounded, color: accent, size: 18.sp),
              ),
              SizedBox(width: 3.2.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      message.subject,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                        height: 1.08,
                      ),
                    ),
                    SizedBox(height: 0.55.h),
                    Text(
                      '${message.sender} / ${message.channel}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 1.35.h),
          Wrap(
            spacing: 2.w,
            runSpacing: 0.8.h,
            children: [
              const _DetailPill(icon: Icons.language_rounded, label: 'English'),
              _DetailPill(icon: Icons.tune_rounded, label: tone),
              _DetailPill(icon: Icons.short_text_rounded, label: length),
              _DetailPill(icon: Icons.schedule_rounded, label: message.time),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailPill extends StatelessWidget {
  const _DetailPill({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final accent = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.6.w, vertical: 0.65.h),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: context.isDarkMode ? 0.13 : 0.08),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: accent.withValues(alpha: 0.14)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: accent, size: 12.5.sp),
          SizedBox(width: 1.w),
          Text(
            label,
            style: context.textTheme.labelSmall?.copyWith(
              color: accent,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryRewritePanel extends StatelessWidget {
  const _HistoryRewritePanel({
    required this.tone,
    required this.length,
    required this.emoji,
    required this.onTap,
  });

  final String tone;
  final String length;
  final String emoji;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final accent = isDark ? AppColors.mintSoft : AppColors.forestGreen;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Container(
          padding: EdgeInsets.all(3.6.w),
          decoration: BoxDecoration(
            color: isDark ? AppColors.cardDark.withValues(alpha: 0.86) : AppColors.white.withValues(alpha: 0.90),
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(color: accent.withValues(alpha: 0.16)),
            boxShadow: AppShadows.small(isDark: isDark),
          ),
          child: Row(
            children: [
              Container(
                width: 11.5.w,
                height: 11.5.w,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: isDark ? 0.14 : 0.10),
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                ),
                child: Icon(Icons.auto_fix_high_rounded, color: accent, size: 18.sp),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Rewrite / Modify AI',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                        height: 1,
                      ),
                    ),
                    SizedBox(height: 0.45.h),
                    Text(
                      '$tone / $length / Emoji: $emoji',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 2.w),
              Icon(Icons.tune_rounded, color: accent, size: 18.sp),
            ],
          ),
        ),
      ),
    );
  }
}

class _HistoryEmailPreviewCard extends StatelessWidget {
  const _HistoryEmailPreviewCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final lines = text.split('\n');
    final subjectLine = lines.isNotEmpty ? lines.first : '';
    final bodyLines = lines.skip(1).join('\n').trim();
    final isDark = context.isDarkMode;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark.withValues(alpha: 0.94) : AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(
          color: isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight,
        ),
        boxShadow: AppShadows.medium(isDark: isDark),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(4.w, 1.55.h, 4.w, 1.25.h),
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.62) : AppColors.backgroundSoft.withValues(alpha: 0.78),
              borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Final Email Preview',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                Icon(
                  Icons.article_outlined,
                  color: isDark ? AppColors.mintSoft : AppColors.forestGreen,
                  size: 17.sp,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(4.5.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subjectLine,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    height: 1.35,
                  ),
                ),
                SizedBox(height: 1.4.h),
                Container(
                  height: 1,
                  color: isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.borderLight,
                ),
                SizedBox(height: 1.6.h),
                SelectableText(
                  bodyLines,
                  style: context.textTheme.bodyMedium?.copyWith(
                    height: 1.65,
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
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

class _HistoryDetailActionDock extends StatelessWidget {
  const _HistoryDetailActionDock({
    required this.onCopy,
    required this.onShare,
    required this.onSend,
  });

  final VoidCallback onCopy;
  final VoidCallback onShare;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return SafeArea(
      minimum: EdgeInsets.fromLTRB(4.w, 0.8.h, 4.w, 1.8.h),
      child: Container(
        padding: EdgeInsets.all(2.8.w),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark.withValues(alpha: 0.96) : AppColors.white.withValues(alpha: 0.98),
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(
            color: isDark ? AppColors.white.withValues(alpha: 0.06) : AppColors.white.withValues(alpha: 0.70),
          ),
          boxShadow: AppShadows.floating(isDark: isDark),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: _CompactDockButton(
                icon: Icons.copy_rounded,
                label: 'Copy',
                onTap: onCopy,
              ),
            ),
            SizedBox(width: 2.w),
            Expanded(
              flex: 3,
              child: _CompactDockButton(
                icon: Icons.share_rounded,
                label: 'Share',
                onTap: onShare,
              ),
            ),
            SizedBox(width: 2.w),
            Expanded(
              flex: 5,
              child: AppPrimaryButton(
                label: 'Send Email',
                icon: Icons.send_rounded,
                onPressed: onSend,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompactDockButton extends StatelessWidget {
  const _CompactDockButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = context.isDarkMode ? AppColors.mintSoft : AppColors.forestGreen;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          height: 5.8.h,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: context.isDarkMode ? 0.10 : 0.06),
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: accent.withValues(alpha: 0.14)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Icon(icon, color: accent, size: 16.sp),
              ),
              SizedBox(width: 1.1.w),
              Flexible(
                flex: 2,
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w900,
                    height: 1,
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
