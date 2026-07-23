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

class GreetingGeneratorPage extends StatelessWidget {
  const GreetingGeneratorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GreetingGeneratorViewModel(),
      child: Consumer<GreetingGeneratorViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Greeting Generator',
            subtitle: 'Birthday, wedding, anniversary, seasonal, and more',
            child: Wrap(
              spacing: 2.w,
              runSpacing: 1.h,
              children: vm.categories.map((item) => AppTag(label: item)).toList(),
            ),
          );
        },
      ),
    );
  }
}

