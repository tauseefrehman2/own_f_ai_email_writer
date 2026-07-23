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
import '../../widgets/message_generator_widgets.dart';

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
                SectionSelect(label: 'Tone', value: vm.tone, items: vm.tones, onChanged: vm.setTone),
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


