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

