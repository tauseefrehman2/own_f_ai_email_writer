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

class MessageGeneratorsPage extends StatelessWidget {
  const MessageGeneratorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MessageGeneratorsViewModel(),
      child: Consumer<MessageGeneratorsViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Message Generators',
            subtitle: 'A clean landing page for every message category',
            child: GridView.builder(
              itemCount: vm.generators.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.08,
                mainAxisSpacing: 2.h,
                crossAxisSpacing: 3.w,
              ),
              itemBuilder: (_, index) {
                final item = vm.generators[index];
                return AppGlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(item.icon, color: AppColors.primary),
                      const Spacer(),
                      Text(item.title, style: context.textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text(item.description, style: context.textTheme.bodySmall),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

