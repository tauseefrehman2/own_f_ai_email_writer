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

class OtherMessageGeneratorsPage extends StatelessWidget {
  const OtherMessageGeneratorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OtherMessageGeneratorsViewModel(),
      child: AppPageScaffold(
        title: 'Other Message Generators',
        subtitle: 'A category gallery for every other message type',
        child: const SimpleCategoryGrid(items: ['Friendship', 'Motivational', 'Sorry', 'Proposal', 'Pickup', 'Funny', 'Compliment', 'Invitation', 'Festival', 'Caption', 'Status', 'Good Morning', 'Good Night', 'Breakup', 'Appreciation']),
      ),
    );
  }
}

