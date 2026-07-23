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

class ValentineGeneratorPage extends StatelessWidget {
  const ValentineGeneratorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ValentineGeneratorViewModel(),
      child: Consumer<ValentineGeneratorViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Valentine Generator',
            subtitle: 'Card-based romantic content categories',
            child: GridView.builder(
              itemCount: vm.categories.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.05,
                mainAxisSpacing: 2.h,
                crossAxisSpacing: 3.w,
              ),
              itemBuilder: (_, index) {
                final item = vm.categories[index];
                return AppGlassCard(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.favorite_rounded, color: AppColors.accent),
                        const SizedBox(height: 8),
                        Text(item, style: context.textTheme.titleMedium),
                      ],
                    ),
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

