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

class TaskManagerPage extends StatelessWidget {
  const TaskManagerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TaskManagerViewModel(context.read<AppRepository>()),
      child: Consumer<TaskManagerViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Task Manager',
            subtitle: 'Action-oriented tasks and deadlines',
            child: Column(
              children: vm.tasks.map((task) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 1.3.h),
                  child: AppGlassCard(
                    child: Row(
                      children: [
                        Icon(task.isCompleted ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, color: task.isCompleted ? AppColors.success : AppColors.warning),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(task.title, style: context.textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text(task.dueDate, style: context.textTheme.bodySmall),
                            ],
                          ),
                        ),
                        AppBadge(label: task.priority, color: task.priority == 'High' ? AppColors.error : task.priority == 'Medium' ? AppColors.warning : AppColors.success),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}

