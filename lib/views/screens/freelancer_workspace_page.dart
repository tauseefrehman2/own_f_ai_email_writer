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

class FreelancerWorkspacePage extends StatelessWidget {
  const FreelancerWorkspacePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FreelancerWorkspaceViewModel(context.read<AppRepository>()),
      child: Consumer<FreelancerWorkspaceViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Freelancer Workspace',
            subtitle: 'Dashboards, clients, projects, messages, payments, tasks, meetings, files, and notes',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSectionGrid(crossAxisCount: 2, children: vm.stats.map((item) => AppStatCard(model: item)).toList()),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Quick Actions', subtitle: 'One-tap access to common workspace actions'),
                SizedBox(height: 1.h),
                Wrap(
                  spacing: 2.w,
                  runSpacing: 1.h,
                  children: const [
                    AppTag(label: 'New Client'),
                    AppTag(label: 'New Project'),
                    AppTag(label: 'New Task'),
                    AppTag(label: 'New Note'),
                  ],
                ),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Clients', subtitle: 'Active and recent client work'),
                SizedBox(height: 1.h),
                ...vm.clients.map((client) => WorkspaceClientTile(client: client)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Projects', subtitle: 'Project progress and budgets'),
                SizedBox(height: 1.h),
                ...vm.projects.map((project) => WorkspaceProjectTile(project: project)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Messages', subtitle: 'Recent communication history'),
                SizedBox(height: 1.h),
                ...vm.messages.map((message) => WorkspaceMessageTile(message: message)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Payments', subtitle: 'Invoices, receipts, and pending amounts'),
                SizedBox(height: 1.h),
                ...vm.payments.map((payment) => WorkspacePaymentTile(payment: payment)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Tasks', subtitle: 'Keep delivery work moving'),
                SizedBox(height: 1.h),
                ...vm.tasks.map((task) => WorkspaceTaskTile(task: task)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Meetings', subtitle: 'Calendar blocks and calls'),
                SizedBox(height: 1.h),
                ...vm.meetings.map((meeting) => WorkspaceMeetingTile(meeting: meeting)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'More hubs', subtitle: 'Open deeper workspace surfaces'),
                SizedBox(height: 1.h),
                WorkspaceHubCard(title: 'Client Profile', subtitle: 'Avatar, history, payments, notes, tasks, timeline', route: AppRoutes.clientProfile, icon: Icons.person_rounded),
                WorkspaceHubCard(title: 'Project Details', subtitle: 'Budget, milestones, files, revisions, timeline', route: AppRoutes.projectDetails, icon: Icons.folder_rounded),
                WorkspaceHubCard(title: 'AI Communication Generator', subtitle: 'Email, WhatsApp, LinkedIn, Fiverr, Upwork, SMS', route: AppRoutes.aiCommunicationGenerator, icon: Icons.chat_bubble_rounded),
                WorkspaceHubCard(title: 'Message History', subtitle: 'Timeline, pinned, favorites, search, and filters', route: AppRoutes.messageHistory, icon: Icons.history_rounded),
              ],
            ),
          );
        },
      ),
    );
  }
}

