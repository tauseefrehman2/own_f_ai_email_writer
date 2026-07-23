import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/helpers/app_ui_actions.dart';
import '../../core/routes/app_routes.dart';
import '../../data/repositories/app_repository.dart';
import '../../models/app_entity_models.dart';
import '../../viewmodels/feature_viewmodels.dart';
import '../../widgets/app_widgets.dart';
import '../../widgets/workspace_feature_widgets.dart';

class LoveMessageGeneratorPage extends StatelessWidget {
  const LoveMessageGeneratorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoveMessageGeneratorViewModel(),
      child: Consumer<LoveMessageGeneratorViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Love Message Generator',
            subtitle: 'Elegant romantic message composition',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(controller: vm.recipientController, decoration: const InputDecoration(labelText: 'Recipient')),
                SizedBox(height: 1.2.h),
                TextField(controller: vm.memoryController, maxLines: 3, decoration: const InputDecoration(labelText: 'Memory')),
                AppCustomizationChips(title: 'Relationship', values: vm.relationships, selected: vm.relationship, onChanged: vm.setRelationship),
                AppCustomizationChips(title: 'Occasion', values: vm.occasions, selected: vm.occasion, onChanged: vm.setOccasion),
                AppCustomizationChips(title: 'Tone', values: vm.tones, selected: vm.tone, onChanged: vm.setTone),
                AppCustomizationChips(title: 'Length', values: vm.lengths, selected: vm.length, onChanged: vm.setLength),
                AppCustomizationChips(title: 'Language', values: vm.languages, selected: vm.language, onChanged: vm.setLanguage),
                AppCustomizationChips(title: 'Emoji', values: vm.emojiLevels, selected: vm.emoji, onChanged: vm.setEmoji),
                SizedBox(height: 2.h),
                AppPrimaryButton(
                  label: 'Generate',
                  onPressed: () => AppUiActions.showMessage(context, 'Love message generated'),
                  icon: Icons.favorite_rounded,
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
                          AppFavoriteIconButton(
                            isFavorite: vm.isFavorite,
                            onPressed: vm.toggleFavorite,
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

