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

class SmartEmailAnalyzerPage extends StatelessWidget {
  const SmartEmailAnalyzerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SmartEmailAnalyzerViewModel(context.read<AppRepository>()),
      child: Consumer<SmartEmailAnalyzerViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Smart Email Analyzer',
            subtitle: 'Summary, contacts, tasks, calendar, and review actions',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSectionGrid(crossAxisCount: 2, children: vm.summary.map((item) => AppStatCard(model: item)).toList()),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Suggested actions', subtitle: 'Review dialog ready insights'),
                SizedBox(height: 1.h),
                ...vm.suggestions.map((suggestion) => Padding(
                      padding: EdgeInsets.only(bottom: 1.h),
                      child: AppGlassCard(
                        child: Row(
                          children: [
                            const Icon(Icons.bolt_rounded, color: AppColors.primary),
                            SizedBox(width: 2.8.w),
                            Expanded(child: Text(suggestion, style: context.textTheme.bodyMedium)),
                            TextButton(
                              onPressed: () {
                                AppConfirmationDialog.show(
                                  context,
                                  title: 'Review suggestion',
                                  message: suggestion,
                                  onConfirm: () => AppUiActions.showMessage(context, 'Suggestion accepted'),
                                );
                              },
                              child: const Text('Review'),
                            ),
                          ],
                        ),
                      ),
                    )),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Contacts', subtitle: 'People and organizations you can follow up'),
                SizedBox(height: 1.h),
                ...vm.contacts.map((contact) => WorkspaceContactTile(contact: contact)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Tasks', subtitle: 'Action items linked to the inbox'),
                SizedBox(height: 1.h),
                ...vm.tasks.map((task) => WorkspaceTaskTile(task: task)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Calendar', subtitle: 'Meetings and time-sensitive updates'),
                SizedBox(height: 1.h),
                ...vm.calendar.map((meeting) => WorkspaceMeetingTile(meeting: meeting)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Deadlines', subtitle: 'Important due dates and reminders'),
                SizedBox(height: 1.h),
                ...vm.deadlines.map((deadline) => WorkspaceDeadlineTile(deadline: deadline)),
              ],
            ),
          );
        },
      ),
    );
  }
}

