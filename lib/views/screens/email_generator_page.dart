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

