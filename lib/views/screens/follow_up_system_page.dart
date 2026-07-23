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

class FollowUpSystemPage extends StatelessWidget {
  const FollowUpSystemPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FollowUpSystemViewModel(context.read<AppRepository>()),
      child: Consumer<FollowUpSystemViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Follow-up System',
            subtitle: 'Reminder cards for upcoming, completed, and pending follow-ups',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 2.w,
                  children: vm.tabs
                      .map(
                        (tab) => AppChip(
                          label: tab,
                          selected: vm.selectedTab == tab,
                          onTap: () => vm.setTab(tab),
                        ),
                      )
                      .toList(),
                ),
                SizedBox(height: 2.h),
                ...vm.reminders.map((task) => WorkspaceTaskTile(task: task)),
              ],
            ),
          );
        },
      ),
    );
  }
}

