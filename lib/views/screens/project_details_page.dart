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

class ProjectDetailsPage extends StatelessWidget {
  const ProjectDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProjectDetailsViewModel(context.read<AppRepository>()),
      child: Consumer<ProjectDetailsViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Project Details',
            subtitle: 'Scope, revisions, files, milestones, and progress',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(vm.project.title, style: context.textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text(vm.project.client, style: context.textTheme.bodySmall),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(value: vm.project.progress),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          AppTag(label: vm.project.status),
                          const Spacer(),
                          Text(vm.project.budget, style: context.textTheme.titleMedium),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text('Remaining: ${vm.project.remaining}', style: context.textTheme.bodySmall),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Milestones', subtitle: 'Tracked delivery stages'),
                SizedBox(height: 1.h),
                ...vm.milestones.map((milestone) => Padding(
                      padding: EdgeInsets.only(bottom: 1.1.h),
                      child: AppGlassCard(
                        child: Row(
                          children: [
                            const Icon(Icons.flag_rounded, color: AppColors.primary),
                            SizedBox(width: 3.w),
                            Text(milestone, style: context.textTheme.titleMedium),
                          ],
                        ),
                      ),
                    )),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Requirements', subtitle: 'Core delivery expectations'),
                SizedBox(height: 1.h),
                ...vm.requirements.map((req) => Padding(
                      padding: EdgeInsets.only(bottom: 1.h),
                      child: AppGlassCard(
                        child: Text(req, style: context.textTheme.bodyMedium),
                      ),
                    )),
              ],
            ),
          );
        },
      ),
    );
  }
}

