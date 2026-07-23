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

class ImportantDatesPage extends StatelessWidget {
  const ImportantDatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ImportantDatesViewModel(context.read<AppRepository>()),
      child: Consumer<ImportantDatesViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Important Dates',
            subtitle: 'Calendar-style cards for recurring events',
            child: Column(
              children: vm.dates.map((date) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 1.3.h),
                  child: AppGlassCard(
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(3.5.w),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(AppRadius.md),
                          ),
                          child: const Icon(Icons.event_rounded, color: AppColors.primary),
                        ),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(date.title, style: context.textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text(date.date, style: context.textTheme.bodySmall),
                            ],
                          ),
                        ),
                        AppTag(label: date.label),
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

