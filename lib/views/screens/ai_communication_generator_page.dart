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

class AICommunicationGeneratorPage extends StatelessWidget {
  const AICommunicationGeneratorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AICommunicationGeneratorViewModel(),
      child: Consumer<AICommunicationGeneratorViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'AI Communication Generator',
            subtitle: 'Email, WhatsApp, LinkedIn, Fiverr, Upwork, and SMS formats',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCustomizationChips(title: 'Format', values: vm.formats, selected: vm.format, onChanged: vm.setFormat),
                AppCustomizationChips(title: 'Tone', values: vm.tones, selected: vm.tone, onChanged: vm.setTone),
                AppCustomizationChips(title: 'Platform', values: vm.platforms, selected: vm.platform, onChanged: vm.setPlatform),
                SizedBox(height: 2.h),
                AppGlassCard(child: Text(vm.preview, style: context.textTheme.bodyMedium)),
                SizedBox(height: 2.h),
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
          );
        },
      ),
    );
  }
}

