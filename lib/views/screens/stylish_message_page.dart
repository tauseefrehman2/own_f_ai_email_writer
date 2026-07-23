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

