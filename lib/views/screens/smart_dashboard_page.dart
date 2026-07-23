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

class SmartDashboardPage extends StatelessWidget {
  const SmartDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SmartDashboardViewModel(context.read<AppRepository>()),
      child: Consumer<SmartDashboardViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Smart Dashboard',
            subtitle: 'Charts UI, statistics, follow-ups, and important schedules',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSectionGrid(crossAxisCount: 2, children: vm.stats.map((item) => AppStatCard(model: item)).toList()),
                SizedBox(height: 2.h),
                AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Performance trend', style: context.textTheme.titleMedium),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 16.h,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: List.generate(
                            6,
                            (index) => Expanded(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 1.w),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  height: (index + 3) * 2.1.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(0.35 + (index * 0.06)),
                                    borderRadius: BorderRadius.circular(AppRadius.md),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Upcoming tasks', subtitle: 'Work that needs attention soon'),
                SizedBox(height: 1.h),
                ...vm.tasks.map((task) => WorkspaceTaskTile(task: task)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Payments', subtitle: 'Revenue activity and pending bills'),
                SizedBox(height: 1.h),
                ...vm.payments.map((payment) => WorkspacePaymentTile(payment: payment)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Meetings', subtitle: 'Scheduled calls and reviews'),
                SizedBox(height: 1.h),
                ...vm.meetings.map((meeting) => WorkspaceMeetingTile(meeting: meeting)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Recent clients', subtitle: 'People who moved through the pipeline'),
                SizedBox(height: 1.h),
                ...vm.clients.map((client) => WorkspaceClientTile(client: client)),
              ],
            ),
          );
        },
      ),
    );
  }
}

