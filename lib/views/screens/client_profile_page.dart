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

class ClientProfilePage extends StatelessWidget {
  const ClientProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ClientProfileViewModel(context.read<AppRepository>()),
      child: Consumer<ClientProfileViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Client Profile',
            subtitle: 'A compact client relationship workspace',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppGlassCard(
                  child: Row(
                    children: [
                      CircleAvatar(radius: 7.w, child: Text(vm.client.avatar)),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(vm.client.name, style: context.textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text('${vm.client.platform} - ${vm.client.status}', style: context.textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Communication history', subtitle: 'Recent messages and threads'),
                SizedBox(height: 1.h),
                ...vm.history.map((message) => WorkspaceMessageTile(message: message)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Payments', subtitle: 'Invoices and payment status'),
                SizedBox(height: 1.h),
                ...vm.payments.map((payment) => WorkspacePaymentTile(payment: payment)),
                SizedBox(height: 2.h),
                AppSectionHeader(title: 'Tasks', subtitle: 'Action items related to the client'),
                SizedBox(height: 1.h),
                ...vm.tasks.map((task) => WorkspaceTaskTile(task: task)),
              ],
            ),
          );
        },
      ),
    );
  }
}

