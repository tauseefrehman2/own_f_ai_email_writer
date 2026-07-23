import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_decorations.dart';
import '../../core/constants/app_gradients.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/constants/app_strings.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/helpers/app_ui_actions.dart';
import '../../core/routes/app_routes.dart';
import '../../data/repositories/app_repository.dart';
import '../../models/app_card_models.dart';
import '../../models/app_entity_models.dart';
import '../../viewmodels/feature_viewmodels.dart';
import '../../viewmodels/theme_viewmodel.dart';
import '../../widgets/app_widgets.dart';

class WorkspacePage extends StatelessWidget {
  const WorkspacePage({super.key});

  @override
  Widget build(BuildContext context) => const WorkspacePageContent();
}

class WorkspacePageContent extends StatelessWidget {
  const WorkspacePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WorkspaceViewModel(context.read<AppRepository>()),
      child: Consumer<WorkspaceViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Workspace',
            subtitle: 'Client work, project tracking, and revenue at a glance',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSectionGrid(
                  crossAxisCount: 2,
                  children: vm.stats.map((item) => AppStatCard(model: item)).toList(),
                ),
                SizedBox(height: 2.2.h),
                AppSectionHeader(
                  title: 'Workspace hubs',
                  subtitle: 'Jump into deeper workspace screens',
                ),
                SizedBox(height: 1.2.h),
                _HubTile(
                  title: 'Freelancer Workspace',
                  subtitle: 'Dashboard, clients, projects, and payments',
                  icon: Icons.work_outline_rounded,
                  route: AppRoutes.freelancerWorkspace,
                ),
                _HubTile(
                  title: 'Smart Dashboard',
                  subtitle: 'Charts, deadlines, follow-ups, and recent clients',
                  icon: Icons.query_stats_rounded,
                  route: AppRoutes.smartDashboard,
                ),
                _HubTile(
                  title: 'Smart Email Analyzer',
                  subtitle: 'Summary, tasks, contacts, and review actions',
                  icon: Icons.analytics_rounded,
                  route: AppRoutes.smartEmailAnalyzer,
                ),
                _HubTile(
                  title: 'Saved Important Dates',
                  subtitle: 'Birthdays, anniversaries, and reminders',
                  icon: Icons.event_note_rounded,
                  route: AppRoutes.savedImportantDates,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HubTile extends StatelessWidget {
  const _HubTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.3.h),
      child: AppGlassCard(
        onTap: () => Navigator.pushNamed(context, route),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Icon(icon, color: AppColors.primary),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(subtitle, style: context.textTheme.bodySmall),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}

