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

