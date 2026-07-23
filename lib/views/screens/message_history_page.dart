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

class MessageHistoryPage extends StatelessWidget {
  const MessageHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MessageHistoryViewModel(context.read<AppRepository>()),
      child: Consumer<MessageHistoryViewModel>(
        builder: (context, vm, _) {
          return AppPageScaffold(
            title: 'Message History',
            subtitle: 'Timeline view with search, filters, pinned, and favorites',
            child: Column(
              children: [
                AppSearchBar(hintText: 'Search messages', onChanged: vm.updateSearch),
                SizedBox(height: 1.6.h),
                SizedBox(
                  height: 5.2.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: vm.filters.length,
                    separatorBuilder: (_, __) => SizedBox(width: 2.w),
                    itemBuilder: (_, index) {
                      final filter = vm.filters[index];
                      return AppChip(
                        label: filter,
                        selected: filter == vm.selectedFilter,
                        onTap: () => vm.setFilter(filter),
                      );
                    },
                  ),
                ),
                SizedBox(height: 1.6.h),
                ...vm.messages.map((message) => Padding(
                      padding: EdgeInsets.only(bottom: 1.2.h),
                      child: AppGlassCard(
                        child: Row(
                          children: [
                            const Icon(Icons.message_rounded, color: AppColors.primary),
                            SizedBox(width: 3.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(message.sender, style: context.textTheme.titleMedium),
                                  const SizedBox(height: 4),
                                  Text(message.subject, style: context.textTheme.labelMedium),
                                  const SizedBox(height: 4),
                                  Text(message.preview, style: context.textTheme.bodySmall),
                                ],
                              ),
                            ),
                            if (message.isPinned) const Icon(Icons.push_pin_rounded),
                          ],
                        ),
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

