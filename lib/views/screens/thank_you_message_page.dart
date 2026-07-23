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
import '../../widgets/message_generator_widgets.dart';

class ThankYouMessagePage extends StatelessWidget {
  const ThankYouMessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThankYouMessageViewModel(),
      child: AppPageScaffold(
        title: 'Thank You Messages',
        subtitle: 'Beautiful gratitude-focused layouts',
        child: const SimpleCategoryGrid(items: ['Professional', 'Heartfelt', 'Short', 'Gift', 'Meeting']),
      ),
    );
  }
}


