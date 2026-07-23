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

class MeetingRequestPage extends StatelessWidget {
  const MeetingRequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MeetingRequestViewModel(),
      child: AppPageScaffold(
        title: 'Meeting Request',
        subtitle: 'Request a meeting with a polished, clear layout',
        child: const SimpleCategoryGrid(items: ['Warm', 'Brief', 'Formal', 'Persuasive']),
      ),
    );
  }
}


